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


Hyper_Configs = {
     ['gerais'] = {
          ['connection'] = {
               ['type'] = 'sqlite';-- Se deseja utiliza o banco de dados sqlite utilize 'sqlite', se deseja utilizar o banco de dados externo mysql utilize 'mysql'.
          };
          ['datas'] = {
               ['id'] = 'ID';
               ['coins'] = 'HS:Coins';
               ['bank'] = 'HS:Saldo'
          };
          ['resoluções'] = { -- Tamanho da interface nas respectivas resoluções, adicione mais seguindo o padrão.
               [ 480 ] = 0.43;
               [ 576 ] = 0.5;
               [ 600 ] = 0.53;
               [ 720 ] = 0.8;
               [ 768 ] = 0.7;
               [ 900 ] = 1.1;
               [ 1050 ] = 1.15;
               [ 1080 ] = 1;
          };
     };
     ['ui-color'] = { -- Configure aqui todas as cores do sistema.
          ['blur'] = true; -- Se deseja desativar coloque false.
          ['color-hex'] = '#C7ACFF';
          ['color-blur'] = { 5, 5, 5, 240 };
          ['color-server'] = { 199, 172, 255 };
          ['color-background'] = { 20, 19, 19 };
          ['color-secondary'] = { 14, 16, 24 };
          ['color-grid'] = { 255, 255, 255, 100 };
          ['color-rect'] = { 27, 29, 38 };
          ['color-texts'] = { 255, 255, 255 };
          ['color-texts-secondary'] = { 97, 104, 117 };
     };
     ['language'] = {
          [ 1 ] = '';
     };
}