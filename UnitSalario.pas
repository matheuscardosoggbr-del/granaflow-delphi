unit UnitSalario;

interface

uses
  System.SysUtils, System.Classes, Vcl.Forms, Vcl.Controls, Vcl.StdCtrls,
  Vcl.Dialogs, Data.DB, FireDAC.Comp.Client, FireDAC.Stan.Param, UnitDMDB;

type
  TFormSalario = class(TForm)
    Titulo: TLabel;
    LValor: TLabel;
    EValor: TEdit;
    BSalvar: TButton;
    procedure FormCreate(Sender: TObject);
    procedure SalvarSalario(Sender: TObject);
  private
    procedure CarregarSalario;
  end;

var
  FormSalario: TFormSalario;

implementation

{$R *.dfm}

procedure TFormSalario.FormCreate(Sender: TObject);
begin
  CarregarSalario;
end;

procedure TFormSalario.CarregarSalario;
var
  Consulta: TFDQuery;
begin
  Consulta := TFDQuery.Create(nil);
  try
    Consulta.Connection := DMDB.DB;
    Consulta.SQL.Text :=
      'SELECT valor FROM salarios WHERE id_usuario = :id_usuario';
    Consulta.ParamByName('id_usuario').AsInteger := UsuarioLogadoId;
    Consulta.Open;

    if not Consulta.IsEmpty then
      EValor.Text := FormatFloat('0.00', Consulta.FieldByName('valor').AsFloat);
  finally
    Consulta.Free;
  end;
end;

procedure TFormSalario.SalvarSalario(Sender: TObject);
var
  Consulta: TFDQuery;
  TextoValor: string;
  Valor: Double;
begin
  TextoValor := Trim(EValor.Text);
  if TextoValor = '' then
  begin
    ShowMessage('Informe o valor do salario.');
    EValor.SetFocus;
    Exit;
  end;

  if not TryStrToFloat(TextoValor, Valor) then
  begin
    TextoValor := StringReplace(TextoValor, '.', '', [rfReplaceAll]);
    TextoValor := StringReplace(TextoValor, ',', '.', [rfReplaceAll]);

    if not TryStrToFloat(TextoValor, Valor, TFormatSettings.Invariant) then
    begin
      ShowMessage('Informe um valor de salario valido.');
      EValor.SetFocus;
      Exit;
    end;
  end;

  if Valor <= 0 then
  begin
    ShowMessage('Informe um valor de salario maior que zero.');
    EValor.SetFocus;
    Exit;
  end;

  Consulta := TFDQuery.Create(nil);
  try
    Consulta.Connection := DMDB.DB;
    Consulta.SQL.Text :=
      'UPDATE salarios SET valor = :valor WHERE id_usuario = :id_usuario';
    Consulta.ParamByName('valor').AsFloat := Valor;
    Consulta.ParamByName('id_usuario').AsInteger := UsuarioLogadoId;
    Consulta.ExecSQL;

    if Consulta.RowsAffected = 0 then
    begin
      Consulta.SQL.Text :=
        'INSERT INTO salarios (id_usuario, valor) ' +
        'VALUES (:id_usuario, :valor)';
      Consulta.ParamByName('id_usuario').AsInteger := UsuarioLogadoId;
      Consulta.ParamByName('valor').AsFloat := Valor;
      Consulta.ExecSQL;
    end;

    ShowMessage('Salario salvo com sucesso.');
  finally
    Consulta.Free;
  end;
end;

end.
