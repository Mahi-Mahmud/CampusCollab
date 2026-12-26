// Same pattern as the search page: XMLHttpRequest, POST, urlencoded data, the answer (text or HTML) comes back in responseText.
// ajax("posts.php", "c=contest", function(text){ ... });
function ajax(url, data, done)
{
    var xhr = new XMLHttpRequest();

    xhr.onreadystatechange = function()
    {
        if(xhr.readyState == 4)
        {
            if(xhr.status == 200)
            {
                done(xhr.responseText);
            }
            else
            {
                done("Server error. Check that Apache and MySQL are running.");
            }
        }
    };

    xhr.open("POST", url, true);

    xhr.setRequestHeader(
        "Content-type",
        "application/x-www-form-urlencoded"
    );

    xhr.send(data);
}

// the red number on the Notifications button
function loadBadge()
{
    ajax("badge.php", "", function(text)
    {
        var n = parseInt(text);
        var badge = document.getElementById("badge");

        if(n > 0)
        {
            badge.textContent = n;
            badge.hidden = false;
        }
        else
        {
            badge.hidden = true;
        }
    });
}

// the Notifications button: open / close the list, and mark everything as read
function showNotifications()
{
    var panel = document.getElementById("panel");

    if(!panel.hidden)
    {
        panel.hidden = true;
        return;
    }

    ajax("notifications.php", "", function(text)
    {
        panel.innerHTML = text;
        panel.hidden = false;

        ajax("mark_read.php", "", function(t)
        {
            loadBadge();
        });
    });
}
