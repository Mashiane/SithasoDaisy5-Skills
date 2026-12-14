# Chapter 8: Authentication Forms, Validation & PocketBase Auth (ch08-auth-security.md)
## SithasoDaisy5 Web Application Layout Blueprint

This blueprint covers verified sign-in forms, inline validation, password confirmation checks, and `SDUIPocketBase` user authentication in SithasoDaisy5 (see [sd5-web-pocketbase](../../sd5-web-pocketbase/SKILL.md) and [SDUIPocketBase](../components/SDUIPocketBase.md)).

---

## 1. Centered Sign-In Card with Client Validation

Use `SDUI5Card` + `SDUI5TextBox` (`Required = True`, `InputType = "password"`) + `SDUI5Button` (`Loading` state during async auth) and surface feedback cleanly without leaking HTML strings (`RULE-ANTI-001`):

```b4j
Sub BuildLoginCard(ParentContainer As SDUI5Container)
    Dim pnlCenter As SDUI5Panel
    pnlCenter.Initialize(Me, "pnlCenter", "pnlCenter")
    pnlCenter.ParentID = ParentContainer.ID
    pnlCenter.Classes = "min-h-screen flex items-center justify-center p-4 bg-base-200"
    BANano.Await(pnlCenter.AddComponent)

    Dim cardAuth As SDUI5Card
    cardAuth.Initialize(Me, "cardAuth", "cardAuth")
    cardAuth.ParentID = pnlCenter.ID
    cardAuth.Width = "w-full max-w-md"
    cardAuth.Shadow = "xl"
    cardAuth.Title = "Sign In"
    BANano.Await(cardAuth.AddComponent)

    Dim txtEmail As SDUI5TextBox
    txtEmail.Initialize(Me, "txtEmail", "txtEmail")
    txtEmail.ParentID = $"${cardAuth.ID}_content"$
    txtEmail.Label = "Email Address"
    txtEmail.InputType = "email"
    txtEmail.Required = True
    BANano.Await(txtEmail.AddComponent)

    Dim txtPassword As SDUI5TextBox
    txtPassword.Initialize(Me, "txtPassword", "txtPassword")
    txtPassword.ParentID = $"${cardAuth.ID}_content"$
    txtPassword.Label = "Password"
    txtPassword.InputType = "password"
    txtPassword.Required = True
    BANano.Await(txtPassword.AddComponent)

    Dim btnSignIn As SDUI5Button
    btnSignIn.Initialize(Me, "btnSignIn", "btnSignIn")
    btnSignIn.ParentID = $"${cardAuth.ID}_actions"$
    btnSignIn.Text = "Sign In"
    btnSignIn.Color = App.COLOR_PRIMARY
    btnSignIn.Width = "w-full"
    BANano.Await(btnSignIn.AddComponent)
End Sub
```

## 2. Password Confirmation & Authenticating via `SDUIPocketBase`

Validate inputs before dispatching network auth calls, verify password confirmation via `SDUI5TextBox.IsMatch`, authenticate users via `USER_AUTH_WITH_PASSWORD`, and enforce server-side PocketBase collection API rules (never rely on client-only checks).

```b4j
Private Sub AuthenticateUser(txtEmail As SDUI5TextBox, txtPassword As SDUI5TextBox, btnSignIn As SDUI5Button)
    Dim email As String = txtEmail.Value.Trim
    Dim pwd As String = txtPassword.Value
    If email.Length = 0 Then
        txtEmail.HintError("Email is required")
        Return
    End If
    If pwd.Length = 0 Then
        txtPassword.HintError("Password is required")
        Return
    End If

    btnSignIn.Loading = True
    Dim pb As SDUIPocketBase
    pb.InitializeOnConnection(Me, Main.PocketBase, "users", Main.PocketBaseURL, "users")
    Dim authRes As Map = BANano.Await(pb.USER_AUTH_WITH_PASSWORD(email, pwd))
    btnSignIn.Loading = False

    If pb.USER_TOKEN.Length > 0 Then
        BANano.Await(pgHome.Show(App))
    Else
        App.ShowToastError("Invalid email or password.")
    End If
End Sub
```
