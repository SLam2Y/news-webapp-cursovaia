document.addEventListener("DOMContentLoaded", function () {
  const question_form  = document.getElementById("question_form");
  const titleField     = document.getElementById("question_title");
  const difficultyField= document.getElementById("question_difficulty");
  const codeField      = document.getElementById("question_code");

  const titleRegex      = /^[a-zA-Z ]+$/; 
  const difficultyRegex = /^\d+$/;
  const codeRegex       = /^\d$/;
  const errorField      = document.getElementById("js_alert");

  question_form.addEventListener("submit", (e) => {
    if (!titleRegex.test(titleField.value.trim())) {
      e.preventDefault();
      alert("Please enter a valid title");
      errorField.textContent = "title is invalid";
      titleField.focus();
    }
    else if(!difficultyRegex.test(difficultyField.value.trim())) {
      e.preventDefault();
      alert("Please enter a valid difficulty");
      errorField.textContent = "difficulty is invalid";
      difficultyField.focus();
    }
    else if(!codeRegex.test(codeField.value.trim())) {
      e.preventDefault();
      alert("Please enter a valid code");
      errorField.textContent = "code is invalid";
      codeField.focus();
    }
  });
});
