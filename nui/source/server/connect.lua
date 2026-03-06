--[[ 
╔══════════════════════════════════════════════════[ www.hyperscripts.com.br ]═════════════════════════════════════════════════════════════╗

                    ██╗  ██╗██╗   ██╗██████╗ ███████╗██████╗     ███████╗ ██████╗██████╗ ██╗██████╗ ████████╗███████╗
                    ██║  ██║╚██╗ ██╔╝██╔══██╗██╔════╝██╔══██╗    ██╔════╝██╔════╝██╔══██╗██║██╔══██╗╚══██╔══╝██╔════╝
                    ███████║ ╚████╔╝ ██████╔╝█████╗  ██████╔╝    ███████╗██║     ██████╔╝██║██████╔╝   ██║   ███████╗
                    ██╔══██║  ╚██╔╝  ██╔═══╝ ██╔══╝  ██╔══██╗    ╚════██║██║     ██╔══██╗██║██╔═══╝    ██║   ╚════██║
                    ██║  ██║   ██║   ██║     ███████╗██║  ██║    ███████║╚██████╗██║  ██║██║██║        ██║   ███████║
                    ╚═╝  ╚═╝   ╚═╝   ╚═╝     ╚══════╝╚═╝  ╚═╝    ╚══════╝ ╚═════╝╚═╝  ╚═╝╚═╝╚═╝        ╚═╝   ╚══════╝
                                                                                                                                                                                                                                       
                                                                                                                                                                                                                                                                                                                                                                                                                               
╚══════════════════════════════════════════════════[ www.hyperscripts.com.br ]═════════════════════════════════════════════════════════════╝
--]]


--# Database


_CMR.TablesName = {
    { name = 'accounts' },
}

if _CMR.Type == "sqlite" then
    _CMR.Connection = dbConnect(_CMR.Type, 'nui/database/mounted_account.db');
else
    _CMR.Connection = exports['[HS]Assets']:getConnection( )
end

if _CMR.Connection then
    outputDebugString( '[www.hyperscripts.com.br] - Banco de dados '..getResourceName(getThisResource( ))..' conectado com sucesso', 4, 142, 124, 195 )
    dbExec( _CMR.Connection, 'CREATE TABLE IF NOT EXISTS accounts ( serial TEXT, account TEXT, password TEXT, email TEXT, avatar INT, stamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP )' )
else
    outputDebugString('[www.hyperscripts.com.br] - Banco de dados não encontrado', 4, 244, 67, 54)
    stopResource(getThisResource( ))
end


addEventHandler( 'onResourceStop', resourceRoot, function( )
    if _CMR.shutdown then return end
    _CMR.SaveData(function( )
        outputDebugString( getResourceName(getThisResource( ))..' ↝ [DB] Todas as informações foram salvas.', 4, 103, 190, 255 )
    end)
end)


addEventHandler( 'onResourceStart', resourceRoot, function( )
    deleteAllDatabase( )
end)


addEventHandler( 'onShutdown', resourceRoot, function( )
    _CMR.shutdown = true
    _CMR.SaveData(function( )
        outputDebugString( getResourceName(getThisResource( ))..' ↝ [DB] Todas as informações foram salvas pelo shutdown.', 4, 103, 190, 255 )
    end)
end)


-- Restart


outputDebugString( getResourceName(getThisResource( ))..' ↝ Carregando conteúdo, aguarde 5 segundos.', 4, 223, 188, 100 )
     local resourceName = getResourceFromName( '[HS]Assets' )
     if resourceName then
          local status = getResourceState( resourceName )
          if status == 'running' then
               assets = exports['[HS]Assets']
          elseif status == 'loaded' then
               outputDebugString('[www.hyperscripts.com.br] - Ligue nosso sistema de [HS]Assets.', 4, 255, 217, 102)
               return stopResource( getThisResource( ) )
          end
     else
          outputDebugString('[www.hyperscripts.com.br] - Não encontramos o sistema [HS]Assets carregado no servidor.', 4, 255, 58, 67)
          outputDebugString('[www.hyperscripts.com.br] - Carregue no servidor e dê um refresh no f8.', 4, 255, 217, 102)
          stopResource( getThisResource( ) )
     end
setTimer(function( )
     outputDebugString(getResourceName(getThisResource( ))..' ↝ carregado com sucesso.', 4, 166, 234, 124 )
     for i, player in ipairs( getElementsByType( 'player' ) ) do
          local account = getAccountName( getPlayerAccount( player ) )
          if not isGuestAccount( getPlayerAccount( player ) ) then

          end
     end
end, 100, 1 )