Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642614;
	b=eWLC+4UqRrUWdUeMkx/lJiqpTqjCS5yCoUcfOXR2EDQF+tLQcmX6FD6WgR+otUwG28Gc
	 PC4OT3LhHofjYDZdJ9TEc8CMsM9mgVvUjmFIJITAVanq8R551qnmrsbnFKstfdYwcSdWR
	 OVTWvZhattAGWhbphKnsODphk/roygCr1jZa8XBMJh4Nn2rIjY0LNNeMcNqhJrYHY2u/R
	 oIHn0IPZ6A9CjwTN9bt7v1wn+smbuNjUkhSqtuLgj6qRwNWn8bxHAvLY0vV99+2DYYb3D
	 J4/WCE/pIv1jPZFLwzHClZhHgOzvm5A/jGKEJlAUDwe1W88DkXzDwgSzqVk9Pf+YHKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642614;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4HGZzgdMaV5nLQ2NoXGDm0mLbmF6q1zBCgqbWAI3syg=;
	b=0AKkNDIV1Mn7nUTQIyvfLbAolHWegmxizv7OtGylMR7NKHcIb1uMAfkzqXYRXonG0Z3P
	 NCDVJic14YM0xKWNsl8qXWHuzvxwGqEOW4OlVO5gN2qZxa+8brMexxbeW+dbxF/SLqPAo
	 Y0eybmvqSHi/PVV+3BcU1n+pVSyf1oiS3s8AGo71xi0+u+5ohIi7zp7lJAo3+IWrTHYpd
	 oLYey6OSudzBt8HR4V72FAUwgvI1Xr5LW4VtwunKiOGQmyUACLHcNYm+AnuUa5CwQNqaG
	 rCU6OlWNnIj8HCdziUUohdjQxwLpl2A3zI9bZqGdBIiZo7aFhSSxH1kAUV4n19eO+eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaGbcsNg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58AA606A31D;
	Mon,  7 Dec 2026 11:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaGbcsNg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CC771F00936;
	Mon,  7 Dec 2026 11:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642613;
	bh=4HGZzgdMaV5nLQ2NoXGDm0mLbmF6q1zBCgqbWAI3syg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TaGbcsNgSA/2fGaLDvxvSSHeqzkGxiOZBM0A0P4LRJysRFE9HE0Lrt8wZdTiY02OO
	 KYxVWthvVYdYDwuulf3wOQ23RshMVKTxM1MfibMAAHmuzYN9uXVcam/FAn3J3bXN0F
	 kYzi44oS49IVttnFWkqVuqwULK1GV+8YyPSBoKIetRUOaTM5ZUqAUyDi3h3TIt3/Jv
	 Rp9nEjHNf6jvlUCjFdu11O2yLS/jRKDktUc1d1evNyjrgdx6vc8l7VFieqUbId6vNY
	 rv6ITocA7ROQF0c3dXinzEKBjw72jPb3f+3yYJq4bZR5wCjf6sBiWSmNDl41YFvR7z
	 EBF9ky8GJKqfA==
Message-ID: <sashiko-outbox-253893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/8] lockdown: bound the status string with scnprintf
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cai Xinchen" <caixinchen1@huawei.com>
Cc: linux-security-module@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261207114433.2340643-7-caixinchen1@huawei.com>
References: <20261207114433.2340643-1-caixinchen1@huawei.com>
 <20261207114433.2340643-7-caixinchen1@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:23:33 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] lockdown: unpaired READ_ONCE() on kernel_locked_down in
  lockdown_read()
--

commit f87f4691c1090d4645bfc2a7dcc95392a0dcb192
Author: Cai Xinchen <caixinchen1@huawei.com>

lockdown: bound the status string with scnprintf

This commit replaces sprintf() with scnprintf() in lockdown_read(),
sizes the local status buffer from the compile-time lengths of the level
labels, and snapshots kernel_locked_down with READ_ONCE() before the
loop.

> diff --git a/security/lockdown/lockdown.c b/security/lockdown/lockdown.c
> index 84efd533fe5a6..ee265deb847fe 100644
> --- a/security/lockdown/lockdown.c
> +++ b/security/lockdown/lockdown.c

[ ... ]

> @@ -134,7 +149,8 @@ static int __init lockdown_lsm_init(void)
>  static ssize_t lockdown_read(struct file *filp, char __user *buf, size_t=
 count,
>  			     loff_t *ppos)
>  {
> -	char temp[80] =3D "";
> +	char temp[LOCKDOWN_STATUS_LEN] =3D "";
> +	enum lockdown_reason locked_down =3D READ_ONCE(kernel_locked_down);
>  	int i, offset =3D 0;

[Severity: Low]
Should this READ_ONCE(kernel_locked_down) be paired with WRITE_ONCE() in
lock_kernel_down()?

lockdown_write() calls lock_kernel_down() without serialization against
lockdown_read(), and lock_kernel_down() still performs a plain store to
kernel_locked_down.  lockdown_is_locked_down() also reads it with a
plain load.

Under KCSAN, READ_ONCE() racing with a plain store is still a data race
and does not prevent store tearing on the writer side, which could cause
lockdown_read() to omit the active-level brackets.

Using WRITE_ONCE() in lock_kernel_down() and READ_ONCE() in
lockdown_is_locked_down() would make the concurrent accesses consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207114433.2340=
643-1-caixinchen1@huawei.com?part=3D6
