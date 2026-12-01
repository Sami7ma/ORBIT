.pragma library

function pad(value) {
    return String(value).padStart(2, "0");
}

// The API's wall-clock fields are represented as a UTC timestamp on purpose.
// Reading UTC fields later avoids accidentally applying the desktop's timezone.
function syncedWallTime(sync, nowMs, fallbackOffsetHours) {
    if (sync && sync.ok) {
        return new Date(sync.wallEpoch + Math.max(0, nowMs - sync.fetchedAt));
    }
    return new Date(nowMs + Number(fallbackOffsetHours || 0) * 3600000);
}

function timeText(date, use24Hour) {
    var hours = date.getUTCHours();
    var minutes = date.getUTCMinutes();
    if (use24Hour) {
        return pad(hours) + ":" + pad(minutes);
    }
    var suffix = hours >= 12 ? "PM" : "AM";
    var twelveHour = hours % 12;
    if (twelveHour === 0) twelveHour = 12;
    return twelveHour + ":" + pad(minutes) + " " + suffix;
}

function secondsText(date) {
    return pad(date.getUTCSeconds());
}

function dateText(date) {
    var days = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"];
    var months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    return days[date.getUTCDay()] + ", " + date.getUTCDate() + " " + months[date.getUTCMonth()];
}

function dayProgress(date) {
    var seconds = date.getUTCHours() * 3600 + date.getUTCMinutes() * 60 + date.getUTCSeconds();
    return seconds / 86400;
}

function fromApiPayload(payload, fetchedAt) {
    if (!payload || typeof payload.year !== "number" || typeof payload.month !== "number" ||
            typeof payload.day !== "number" || typeof payload.hour !== "number" ||
            typeof payload.minute !== "number") {
        throw new Error("The time service returned an unexpected response.");
    }
    var wallEpoch = Date.UTC(payload.year, payload.month - 1, payload.day,
                             payload.hour, payload.minute,
                             Number(payload.seconds || 0), Number(payload.milliSeconds || 0));
    return {
        ok: true,
        wallEpoch: wallEpoch,
        fetchedAt: fetchedAt,
        dstActive: Boolean(payload.dstActive)
    };
}
