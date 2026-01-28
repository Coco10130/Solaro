const buildOtpEmail = (otp) => {
  return `
  <div style="background:#f6f7fb;padding:40px 0;font-family:Arial,Helvetica,sans-serif;">
    <div style="max-width:520px;margin:0 auto;background:#ffffff;border-radius:12px;overflow:hidden;box-shadow:0 6px 18px rgba(0,0,0,.08);">

      <div style="padding:28px;text-align:center;border-bottom:1px solid #eee;">
        <h1 style="margin:0;font-size:22px;letter-spacing:1px;color:#111;">
          ✨ Solaro
        </h1>
        <p style="margin:6px 0 0;color:#777;font-size:13px;">
          Your Daily Astrology Companion
        </p>
      </div>

      <div style="padding:32px;color:#333;">
        <h2 style="margin-top:0;font-weight:600;">Verify Your Email</h2>

        <p style="font-size:14px;line-height:1.6;color:#555;">
          Use the 6-digit code below to continue. This helps us make sure it’s really you.
        </p>

        <div style="margin:28px 0;text-align:center;">
          <span style="
            display:inline-block;
            letter-spacing:6px;
            font-size:28px;
            font-weight:600;
            background:#fafafa;
            padding:14px 28px;
            border-radius:8px;
            border:1px solid #e6e6e6;
            color:#111;">
            ${otp}
          </span>
        </div>

        <p style="font-size:13px;color:#777;">
          This code expires in <b>5 minutes</b>.  
          If you didn’t request this, you can safely ignore this email.
        </p>
      </div>

      <div style="padding:20px;text-align:center;background:#fafafa;font-size:12px;color:#999;">
        © ${new Date().getFullYear()} Solaro · Astrology with clarity 🌙
      </div>

    </div>
  </div>
  `;
};

module.exports = { buildOtpEmail };
