local HttpService = game:GetService("HttpService")

local function getRequest()
    local f = (type(request) == "function" and request)
        or (type(http_request) == "function" and http_request)
        or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
        or (type(http) == "table" and type(http.request) == "function" and http.request)
    return f
end

local function validWebhook(url)
    return type(url) == "string"
        and (url:match("^https://discord%.com/api/webhooks/%d+/[%w_%-]+$")
          or url:match("^https://discordapp%.com/api/webhooks/%d+/[%w_%-]+$")) ~= nil
end

-- Sends one request, honours a single 429 retry_after. Returns ok, statusCode.
local function send(req, opts)
    for attempt = 1, 2 do
        local ok, res = pcall(req, opts)
        if not ok or type(res) ~= "table" then return false, -1 end
        local code = tonumber(res.StatusCode) or -1
        if code >= 200 and code < 300 then return true, code end
        if code == 429 and attempt == 1 then
            local wait = 2
            pcall(function() wait = HttpService:JSONDecode(res.Body).retry_after or 2 end)
            task.wait(math.clamp(tonumber(wait) or 2, 0.5, 10))
        else
            return false, code
        end
    end
    return false, 429
end

local function webhookFile(req, filename, text, caption)
    local boundary = "----APLRecon" .. HttpService:GenerateGUID(false):gsub("-", "")
    local payload = HttpService:JSONEncode({ username = CONFIG.WebhookName, content = caption })
    local body = table.concat({
        "--" .. boundary,
        'Content-Disposition: form-data; name="payload_json"',
        "Content-Type: application/json",
        "",
        payload,
        "--" .. boundary,
        string.format('Content-Disposition: form-data; name="files[0]"; filename="%s"', filename),
        "Content-Type: text/plain",
        "",
        text,
        "--" .. boundary .. "--",
        "",
    }, "\r\n")
    return send(req, {
        Url = CONFIG.WebhookUrl, Method = "POST",
        Headers = { ["Content-Type"] = "multipart/form-data; boundary=" .. boundary },
        Body = body,
    })
end

local function webhookChunks(req, text, caption)
    local chunks, i = {}, 1
    while i <= #text and #chunks < 30 do              -- bounded: 30 messages max
        chunks[#chunks + 1] = text:sub(i, i + 1899)
        i += 1900
    end
    for n, c in ipairs(chunks) do
        local ok, code = send(req, {
            Url = CONFIG.WebhookUrl, Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = HttpService:JSONEncode({
                username = CONFIG.WebhookName,
                content = (n == 1 and (caption .. "\n") or "") .. "```\n" .. c:gsub("```", "'''") .. "\n```",
            }),
        })
        if not ok then return false, code end
        task.wait(0.6)                                -- stay under webhook rate limit
    end
    if i <= #text then print("[UIRecon] chunk cap hit, rest only in local file") end
    return true, 200
end

local function flush(tag)
    local text = table.concat(out, "\n")
    local file = string.format("APL_UIRecon_%s_%d.txt", tag, os.time())
    print(string.format("[UIRecon] %s done, %d lines, %d bytes", tag, #out, #text))

    if type(writefile) == "function" then               -- always keep a local copy
        local ok, err = pcall(writefile, file, text)
        print(ok and ("[UIRecon] wrote " .. file) or ("[UIRecon] writefile failed: " .. tostring(err)))
    end

    local req = getRequest()
    if not validWebhook(CONFIG.WebhookUrl) then
        print("[UIRecon] WebhookUrl unset or malformed, skipping Discord")
    elseif not req then
        print("[UIRecon] no request function in this environment, skipping Discord")
    else
        task.spawn(function()
            local caption = string.format("**%s** | PlaceId %d | PlaceVersion %d", tag, game.PlaceId, game.PlaceVersion)
            local ok, code = webhookFile(req, file, text, caption)
            if ok then
                print("[UIRecon] sent to Discord as file")
            else
                print(string.format("[UIRecon] file upload failed (%d), trying chunks", code))
                local ok2, code2 = webhookChunks(req, text, caption)
                print(ok2 and "[UIRecon] sent to Discord as chunks"
                          or string.format("[UIRecon] Discord failed (%d)", code2))
            end
        end)
    end

    if type(setclipboard) == "function" then pcall(setclipboard, text) end
    table.clear(out)
end
