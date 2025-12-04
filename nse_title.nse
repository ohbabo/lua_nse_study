local shortport = require "shortport"
local http_client = require "http"
local pcre = require "pcre"


categories = {"safe"}

portrule = shortport.http


action = function(host,port)

    local url = "/twiki/TWikiDocumentation.html"

    local res = http_client.get(host,port,url)

    if(res.status==200) then

        local re = pcre.new("<title>(.*)</title>",0,"c")
        local s,e,t = re:exec(res.body,0,0) 
        


        if s then
            return t[1]

        end
    
    end

end