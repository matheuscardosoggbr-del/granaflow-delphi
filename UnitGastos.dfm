object FormGastos: TFormGastos
  Left = 0
  Top = 0
  Caption = 'GranaFlow - Gastos'
  ClientHeight = 520
  ClientWidth = 850
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  DesignSize = (
    850
    520)
  PixelsPerInch = 96
  TextHeight = 13
  object LTitulo: TLabel
    Left = 16
    Top = 16
    Width = 147
    Height = 29
    Caption = 'Meus gastos'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LDescricao: TLabel
    Left = 16
    Top = 58
    Width = 46
    Height = 13
    Caption = 'Descri'#231#227'o'
  end
  object LValor: TLabel
    Left = 282
    Top = 58
    Width = 24
    Height = 13
    Caption = 'Valor'
  end
  object LData: TLabel
    Left = 418
    Top = 58
    Width = 23
    Height = 13
    Caption = 'Data'
  end
  object LCategoria: TLabel
    Left = 560
    Top = 58
    Width = 47
    Height = 13
    Caption = 'Categoria'
  end
  object FDescricao: TDBEdit
    Left = 16
    Top = 78
    Width = 250
    Height = 21
    DataField = 'descricao'
    DataSource = DMDB.DsGastos
    TabOrder = 0
  end
  object FValor: TDBEdit
    Left = 282
    Top = 78
    Width = 120
    Height = 21
    DataField = 'valor'
    DataSource = DMDB.DsGastos
    TabOrder = 1
  end
  object FData: TDBEdit
    Left = 418
    Top = 78
    Width = 120
    Height = 21
    DataField = 'data_gasto'
    DataSource = DMDB.DsGastos
    MaxLength = 10
    TabOrder = 2
  end
  object FCategoria: TComboBox
    Left = 560
    Top = 78
    Width = 180
    Height = 21
    Style = csDropDownList
    TabOrder = 3
    OnChange = CategoriaAlterada
  end
  object BNovo: TButton
    Left = 16
    Top = 115
    Width = 80
    Height = 25
    Caption = 'Novo'
    TabOrder = 4
    OnClick = NovoGasto
  end
  object BSalvar: TButton
    Left = 102
    Top = 115
    Width = 80
    Height = 25
    Caption = 'Salvar'
    TabOrder = 5
    OnClick = SalvarGasto
  end
  object BExcluir: TButton
    Left = 188
    Top = 115
    Width = 80
    Height = 25
    Caption = 'Excluir'
    TabOrder = 6
    OnClick = ExcluirGasto
  end
  object FNavigator: TDBNavigator
    Left = 282
    Top = 115
    Width = 240
    Height = 25
    DataSource = DMDB.DsGastos
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
    TabOrder = 7
  end
  object FGrid: TDBGrid
    Left = 16
    Top = 161
    Width = 796
    Height = 300
    Anchors = [akLeft, akTop, akRight, akBottom]
    DataSource = DMDB.DsGastos
    TabOrder = 8
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Tahoma'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'id_gasto'
        Title.Caption = 'C'#243'digo'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'id_usuario'
        Title.Caption = 'Usu'#225'rio'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'id_categoria'
        Title.Caption = 'Categoria'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'descricao'
        Title.Caption = 'Descri'#231#227'o'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'valor'
        Title.Caption = 'Valor'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'data_gasto'
        Title.Caption = 'Data do gasto'
        Visible = True
      end>
  end
end
