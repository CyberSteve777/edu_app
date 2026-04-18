import 'package:serverpod/serverpod.dart';

/// Корневая страница: вход главного администратора (редирект в панель после POST на /admin/login).
class RootLoginRoute extends Route {
  RootLoginRoute() : super(methods: {Method.get});

  @override
  Future<Result> handleCall(Session session, Request request) async {
    final body = '''
<!DOCTYPE html>
<html lang="ru"><head><meta charset="utf-8"/><meta name="viewport" content="width=device-width"/>
<title>Вход администратора</title>
<style>
:root { --bg:#0f0f12; --card:#1a1a20; --fg:#f4f4f5; --muted:#a1a1aa; --border:#27272a; --primary:#6366f1; }
*{box-sizing:border-box}
body{margin:0;min-height:100vh;display:flex;align-items:center;justify-content:center;background:var(--bg);color:var(--fg);font-family:system-ui,-apple-system,sans-serif}
.card{width:100%;max-width:400px;background:var(--card);border:1px solid var(--border);border-radius:12px;padding:28px}
h1{font-size:20px;margin:0 0 6px;font-weight:600}
p{color:var(--muted);font-size:14px;margin:0 0 20px}
label{display:block;font-size:13px;margin-bottom:6px;color:var(--muted)}
input{width:100%;padding:10px 12px;border-radius:8px;border:1px solid var(--border);background:#0b0b0e;color:var(--fg);margin-bottom:14px}
button{width:100%;padding:12px;border:none;border-radius:8px;background:var(--primary);color:#fff;font-weight:600;cursor:pointer}
.hint{margin-top:16px;font-size:12px;color:var(--muted)}
a{color:var(--primary)}
</style></head><body>
<div class="card">
<h1>Администрирование</h1>
<p>Войдите, чтобы открыть панель управления.</p>
<form method="post" action="/admin/login">
<label>Имя пользователя</label>
<input type="text" name="username" autocomplete="username" required/>
<label>Пароль</label>
<input type="password" name="password" autocomplete="current-password" required/>
<button type="submit">Войти</button>
</form>
<p class="hint">ЭОС для обучающихся: <a href="/edu">перейти к приложению</a></p>
</div>
</body></html>
''';
    return Response.ok(body: Body.fromString(body));
  }
}
