local shortport = require "shortport"
local http_client = require "http"

description = [[
    Service Test Page
]]

categories = {"safe"}

--포트규칙 default-- 

portrule = shortport.http 

--액션 입력값--

action = function(host, port)
    local url = "/twiki/TWikiDocumentation.html"

    local res = http_client.get(host,port,url)
    
    if(res.status == 200) then
        return res.body
    end
end