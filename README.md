# 🤝 Aqui um readme.md, para você se organizar com o seu projeto.


- alguns copy/paste do render.lua:

    ```
    _dxDrawImage( 0, 0, screenWidth, screenHeight, 'nui/interface/background.png' )
    ```

    ```     
    dxDrawImage( 'login', 1714, 0 - animation, 58, 32, 'nui/interface/logo.png' )
    ```
    
    ``` 
    dxDrawText( 'login', 'PAINEL DE LOGIN', 0, 265 - animation, 150, 58, tocolor( unpack( color['color-texts'] ) ), 1.0, util.Fonts( 'sfpro-bold.ttf', 24 ), 'left', 'center', false, true )
    ```
    
    ```
    dxDrawSVG( 'login', 0, 406 - animation, 357, 54, 'nui/interface/input.svg', 0, 0, 0, tocolor( 255, 255, 255, 100 ) )
    ```

    ```
    util.editBox( 'login', 'user', true )
    ```

    ```
    util.drawRect( 'login', 0, 610 - animation, 134, 57, 5, hover( 'login:btn:register', util.Cursor( 'login', 0, 610 - animation, 134, 57 ), { 50, 50, 50, 50 }, color['color-server'], 0.05, true ) )
    ```


            --# Grid
          if check and ( options.grids[ 'accounts' ] and #options.grids[ 'accounts' ] or 0 ) > 3 then
               util.dxCreateScrollBar( 'grid:accounts', 'login', 1063, 399, 4, 178, {using = color['color-server'], scroll = color['color-server'], background = {21, 21, 21, 100}}, false, {
                    table = ( options.grids[ 'accounts' ] or { } ),
                    numScroll = 1,
                    max = 3,
                    areascroll = { 707, 393, 364, 191 },
                    disable = false;
               })
          end

          for i = 1, 3 do
               local data = util.getValueIndex( 'grid:accounts' ) or 0 
               local value = ( options.grids[ 'accounts' ] or { } )[i + data]
               if value then
                    dxDrawSVG( 'login', 710, 399 - 62 + i * 62 - animation, 343, 54, 'nui/interface/grid_5.svg', 0, 0, 0, hover( 'modal:grid:'..i, ( util.Cursor( 'login', 710, 399 - 62 + i * 62, 343, 54 ) or options.selected == value.account ), { 255, 255, 255, 255 }, { 100, 100, 100 }, 0.05 ) )
                    dxDrawSVG( 'login', 726, 414 - 62 + i * 62 - animation, 24, 24, 'nui/interface/user.svg', 0, 0, 0, hover( 'modal:grid:1:'..i, ( util.Cursor( 'login', 710, 399 - 62 + i * 62, 343, 54 ) or options.selected == value.account ), { 255, 255, 255, 255 }, color['color-server'], 0.05 ) )
                    dxDrawText( 'login', value.account, 760, 416 - 62 + i * 62 - animation, 88, 21, hover( 'modal:grid:2:'..i, ( util.Cursor( 'login', 710, 399 - 62 + i * 62, 343, 54 ) or options.selected == value.account ), color['color-texts-secondary'], color['color-server'], 0.05 ), 1.0, util.Fonts('roboto-regular.ttf', 18), 'left', 'center' )
               end
          end

          local row = math.floor( ( i - 1) / 1 )
          local col = ( i - 1 ) % 6

          + row * 70
          + col * 70


          hover( 'login:btn:close', util.Cursor( 'login', 710, 622 - animation, 134, 57 ), { 50, 50, 50, 50 }, color['color-server'], 0.05, true )
