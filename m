Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797133553;
	b=46sEBH72WGKXJT30AvDbHyFKIiBIJdbVnMp2p/YpWLeOXepBs1eQuU5CHRe+9fYEbbOy
	 sjbJ9FMS6a90SC5/44mlqOEoufE5i+UdHVqjp3G6cMkZPtQs5i3YmjqvSo6BV96X66RIa
	 I/+cJ1Al8AcvkECnuc5y3GytScaFMiZWgIAvWLtH6/u3gRIxtE90n3QKaPYdofphi2p7U
	 0BrlA88H6ofbuzKK8fvFEjAlzvSUd8ZfHOyt4yLjWM6xUzgUlBwE+AQMGPfUeEO2xXjYr
	 CqVgmm88P+wtbCqNwDSGF1Jwq2sNtQrmXiQoQBfUKV66qCcgEc8+PJU4EeLgQmAOZLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WBgi5wqIuD7ouqJ3lrvHGjkxW9+jVc45u4B1uUXbOCk=;
	b=anRB93LSTxM+OyyZYK6YSvtqvCTUT/fRoxg7e9d/rLxXEn2p+2QBKUrVdhnYr22u1QGM
	 xK0DR5x6Ljq0MB2mSVWsfkiceA3zDreFytt8zDv2tDdKRVKaf5uSZSGtEuxJ/glJN4JnO
	 5orNQnV3/obam/Mg/cn5ID4v7pn7KF7Nx/pFmRWrS5387LaFXVaGxEPSbo2oBMG2UA2DD
	 OMQKjmn41MknfhJiNcaLu7VrpTWULSBUDx6x7hFSix/im4Jt/+YtkK/X6CqZ08NAdWQcV
	 zSuv97AY3Ehx7FNqs0NiDhjhawbn4AkB0/9HhTFb2Qr24/mMaxYHwkR58TK4bSjOrUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pmhXDOm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7E1606A31D
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 03:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC7E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pmhXDOm
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4a85c656c58so1107656fac.3
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 19:45:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797133551; cv=none;
        d=google.com; s=arc-20260327;
        b=YTDQvJC6COv8shybkk9siL5o22jwSPsXo5PC7bDVvi/YaCe+XQUKoCrwcDpzcZLAo/
         ascrL7awYyxnK/VNV4BGvaXqpRn2sOw1ViysU0SjTsC7gdYjHpmkvg1Nc3slkKT/83zx
         XaEZH6IcM6EmHPf2EUx0WrBrykYLuUnvx0139L1bqZq8UhDyiHWnAGGQVNLLV7q8HJMu
         Hxuwqe7i0pfpHBfkw+VS/KM5MGJOguhadpQI8nwL4W7PF3sv5uxN3iPouUtODjwm+euM
         OhXPOVp4tSzRB/9c0SS8K08qoPxbeG2uHEmn5dZH+sy2V9KDV5CUpf5DFnXJkQ2PXQgB
         ykNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WBgi5wqIuD7ouqJ3lrvHGjkxW9+jVc45u4B1uUXbOCk=;
        fh=uDPo5ls3PWCyuTYtXnHyGkdntJZfjr8rmdYOvJxszX0=;
        b=Vnuu4sloX/vzZaLkUpijlkZ5hpoBOUY0GdZr4paNj549/bB85QymJrU7eF34QpMCmY
         4dRf8Txm91TmFhWIGj1+G0yPw8fhJQO9kFt963HwYYbBFVOFepynGEBeO3Obwini+/7A
         0DA10zlCUzNhnJn0OjmYZDy0EeM8zsUlKoFMom0kepQKv3HSMbM2zuJLjAsZRPlQbpbN
         j1ARkHFkrjk8b2Qg5PJZenetBloODmEH1xoQLpcFrZFyc/CVG7gSG5PMcKxRHW976iCt
         hmC80AAPoXzB4MkkfOHfm3jtxt3d1N3wpUt2yZSONVu6tuBCg3Hp/gFdQUkYwT0qadCi
         uRXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797133551; x=1797738351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WBgi5wqIuD7ouqJ3lrvHGjkxW9+jVc45u4B1uUXbOCk=;
        b=0pmhXDOm6QrSY6r7ESTQ1045j6KLGjnYtgZnJ2qOiGGjEBNdky/zjhyVgDVJdrFOH+
         /Liyo1XG5YwcaOklgtbH5PuKT7yamBKGyuBhDN78jy/yUEJ6qZIGKtmoUGbNnCP//X6z
         KeLs1YJINNC7GAMinWXbSLS6hZA4XKCqRYD/EXlJAr/GXmVcCjOc5FAlDvFctAharBLy
         oAlStlw8wnK8pbNvlXT7PZ5mWKw3jvbwzC1o7FhF+1YntZ7M7PVd5mLWeaK9vZlHxVOt
         FeevYjE5o1RXOsTfjclOH6REY+gN0/HwETFlHC4YS5Pp0TPcxAQG0KZunlN241n4p+hS
         55Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797133551; x=1797738351;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WBgi5wqIuD7ouqJ3lrvHGjkxW9+jVc45u4B1uUXbOCk=;
        b=KpK0A/ejr9AUQtSwMBZxCIkeMqGk7EeZu8Y4FpKOcnV4Ynj8QX3n11kxZuQU5AP16X
         wd/ju4EQGleLk0BFjMDbvkp0PE/KNVrfEjQ/TUU6eMqOKTck3PPDmE8FlvsZWOUqp1Hi
         x3eI4o1eEkwHiIC0O5yie3PVvtCVbL+j4qf0Jj5E13qea8ybbeRc4Aa8HzbKWW/mw910
         0YSYSFlUPXQFbK2u1QwA0L5yXhhakx2NR1yZwpryUpCtJsTKYiWtoqWCoPeeYqi0YKPT
         bOMr222PAxd5XHR3ocpCQM63rtDBRiCKYfCOw2eKX2hOGE8AYqDEsrDfzcl8nhoKlrTN
         sVvA==
X-Forwarded-Encrypted: i=1; AL+hErFDQpN+nGHa9Fnzh9m2k+Y+I8xxdI7wIp948vNQtJ/IgIhzvuh6i+77g4Wrg34eGcer6/I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zMGPS5DDI+NQQOv4h3oYkPuZ2CyKW08bXu+NiEodvwUUpek6M
	SU7Mc94XxRhLEmZdvQ7HsykwoM9/hfU3LzTy0CZjaCJC8Pg3fn/CIvzzoUAwy4HJspw6x1a7S6b
	XUMMq8cZjJimwEW4N069DL8nCe95WjeY=
X-Gm-Gg: AZFdTZcX8G1YMxmHJzg458H4qYu2uMv9jBHNtb/5yGiTtYC5RaXH+ptHwubDLpKd82T
	YAjseMfAJezqSsea+i7YSMl7slSQA8DROybF4isrBJ+PA1szJC4g/tgBx+HYrsshcecICRcNBGU
	NpKo9HymQeoW3BcYULkkfHs67TjFfAnqjeb3Q05JTpGETuk3wCaefdYzFMSYLNsBtiKH0YVi/mj
	uNSKYLLTxGMfBa9QYVAR4zQMNIuoF7uxkMgxV9hbA1D3VSTgGHCm/BJ4TvJZH14nEdHcJdIevux
	NtB2YTvj7whzHiQ3l/HdvA+Iw1xZR+YZpIh+kdHTWcrkwSxgY29xareydnM501XY1/B3kYQGRTf
	jJiIET689D5GNL5wflk94uvrwSRAxOCwIz+GRj+un+Lfk71+NJqZipxaStJLtx6XKjpBM+GH2c5
	Sb3VWbU0aVzVnAju629/ZxCdhJPAQEeoWTUd/ycZxDEiAJhTqjC/E=
X-Received: by 2002:a05:6870:612c:b0:4a8:bbb0:bcaf with SMTP id
 586e51a60fabf-4fe2ac1c269mr3124985fac.27.1797133551603; Sat, 12 Dec 2026
 19:45:51 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209062415.1395606-1-bjorn@kernel.org>
In-Reply-To: <20261209062415.1395606-1-bjorn@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sun, 13 Dec 2026 11:45:15 +0800
X-Gm-Features: Aa3M54pTTdWFoGE_icBvKkm5Fr6hDsJ8iyTV0qwKsVY-esFktDd0ktqji2zkFek
Message-ID: <CAL+tcoCMCBKL-g1iODuNCZGoC9s7FkQvVWpD+Cs57MPfyzW58Q@mail.gmail.com>
Subject: Re: [PATCH net v2] xsk: Annotate the lockless accesses of cached_need_wakeup
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	Stanislav Fomichev <sdf@fomichev.me>, Simon Horman <horms@kernel.org>, 
	Jonathan Lemon <jonathan.lemon@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:24=E2=80=AFPM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
>
> Drivers set and clear the need_wakeup flags of a buffer pool from
> their NAPI, while sendmsg, recvmsg and poll read them without a lock.
> Currently, the RX and TX flags share one byte, and all accesses are
> plain. RX and TX may run in different NAPIs, as on igb with separate
> RX and TX vectors. Then the helpers of one direction read the byte
> while the other changes it, and two updates at once could lose one.
>
> KCSAN reports the race with igb in zero-copy mode:
>
>   BUG: KCSAN: data-race in xsk_clear_rx_need_wakeup / xsk_poll
>
>   read-write to 0xffff0000ca569ba5 of 1 bytes by interrupt on cpu 0:
>    xsk_clear_rx_need_wakeup+0x6c/0x90
>    igb_clean_rx_irq_zc+0xac0/0xb28
>    igb_poll+0x7ac/0x20c8
>    __napi_poll+0x64/0x218
>    net_rx_action+0x2c4/0x670
>
>   read to 0xffff0000ca569ba5 of 1 bytes by task 328 on cpu 2:
>    xsk_poll+0x14c/0x2e8
>    sock_poll+0x158/0x180
>    do_sys_poll+0x520/0x8a8
>
>   value changed: 0x03 -> 0x02
>
> Keep each direction in a field of its own, with a single writer, and
> access the fields with READ_ONCE() and WRITE_ONCE(). Poll reads each
> field once. The TX flag still starts set at bind, also in copy mode
> and for drivers that never clear it. The ring flags are still set
> before the cached flags, as before.
>
> Found with KCSAN on igb in QEMU, with a zero-copy socket whose FILL
> ring runs dry. Without this patch, a run gives 103 reports, or 257
> with RX and TX vectors on different CPUs. An AI review of v1 found the
> plain reads it left, which still give 3 reports there. With this patch
> there are none, and the AF_XDP selftests on igb and veth are
> unchanged. Not tested on hardware.
>
> Fixes: 77cd0d7b3f25 ("xsk: add support for need_wakeup flag in AF_XDP rin=
gs")
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>

> ---
> Changes in v2:
> - Keep RX and TX in separate fields, so that the helpers of one
>   direction do not read or write the other's, and no update can be
>   lost. Read them with READ_ONCE() in the helpers too (Sashiko).
> - Say how the race was found and how the patch was tested.
> - v1: https://lore.kernel.org/netdev/20261207160128.3797634-1-bjorn@kerne=
l.org/
>
>  include/net/xsk_buff_pool.h |  3 ++-
>  net/xdp/xsk.c               | 27 +++++++++++++++------------
>  net/xdp/xsk_buff_pool.c     |  2 +-
>  3 files changed, 18 insertions(+), 14 deletions(-)
>
> diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
> index 02e89350faf9..cc2bb8aaff45 100644
> --- a/include/net/xsk_buff_pool.h
> +++ b/include/net/xsk_buff_pool.h
> @@ -85,7 +85,8 @@ struct xsk_buff_pool {
>         u32 tx_zc_pending_descs;
>         u32 xdp_zc_max_segs;
>         u8 tx_metadata_len; /* inherited from umem */
> -       u8 cached_need_wakeup;
> +       u8 cached_rx_need_wakeup;
> +       u8 cached_tx_need_wakeup;

From what I can tell, this field will conflict with one of the
patches[1] I posted to the -next branch finally. Probably then we will
do some adjustments around this.

I like this split since it avoids touching/dirtying the same field in
different paths.

[1]: https://lore.kernel.org/all/20261210234743.71506-7-kerneljasonxing@gma=
il.com/

Thanks,
Jason
