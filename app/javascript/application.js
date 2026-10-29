// Entry point for the build script in your package.json
import "@hotwired/turbo-rails"
import "./controllers"

 //「 HTMLの読み込みが完了したら 」この中の処理を実行する、という意味
document.addEventListener("turbo:load", function() {
  // ① name="answer_id" かつ type="radio" の要素を全て取得する
  const radios = document.querySelectorAll('input[name="answer_id"]');
  // ② 取得した要素(複数)に対して、1つずつ処理を行う
  radios.forEach(function(radio) {
    // ③ 「選択された( change )」タイミングを検知する
    radio.addEventListener("change", function() {
      // ④ このラジオボタンが属しているフォームを取得し、送信する
      console.log("フォームを送信します");
      this.form.submit();
    });
  });
});