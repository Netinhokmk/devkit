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


-- Globals


config = Hyper_Configs
gerais = config['gerais']
color = config['ui-color']
screens = { }
options = {
    grids = {
        accounts = { };
    };
    anims = {
        atual = 490;
        cache = 490;
    };
    password = {
        show = false;
    };
    modal = false;
    account = false;
    selected = false;
    section = 'loadscreen';
};


-- Parents


createParent( 'login', 1778, 907, 2, 2 )


-- Create Render


setTimer( function( )
    if not util.isRender( render_main ) then
        showCursor( true )
        createScreen( 'login' )
        util.createRender( render_main, 0 )
    end
end, 5000, 1 )


screens[ 'login' ] = {
    init = function( )
        util.dxDestroyAllEditBox( )
        util.createEditBox( 'user', 'login', 50, 423, 254, 21, {using = false, font = util.Fonts('sfpro-regular.ttf', 18), masked = false, onlynumber = false, wordbreak = false, textalign = 'left', textalignY = 'center', maxcharacters = 20, othertext = 'Usuário', text = color['color-texts-secondary'], selected = {color['color-server'][1], color['color-server'][2], color['color-server'][3], 100}}, true)
        util.createEditBox( 'password', 'login', 50, 485, 254, 21, {using = false, font = util.Fonts('sfpro-regular.ttf', 18), masked = true, onlynumber = false, wordbreak = false, textalign = 'left', textalignY = 'center', maxcharacters = 20, othertext = 'Senha', text = color['color-texts-secondary'], selected = {color['color-server'][1], color['color-server'][2], color['color-server'][3], 100}}, true)
    end;
    destroy = function( )
        util.dxDestroyEditBox( 'user' )
        util.dxDestroyEditBox( 'password' )
    end;
    close = function( )
        if util.isRender( render_main ) then
            util.backLerps( 'animation', render_main )
            showCursor( false )
            util.dxDestroyAllEditBox( )
        end
    end;
    click = function( button, state )
        if util.Cursor( 'login', 225, 546, 125, 22 ) then
            util.dxDestroyAllEditBox( )
            createScreen( 'register' )
        end
    end;
};