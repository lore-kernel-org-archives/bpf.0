Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849910;
	b=NzO0ITTRGxrjWC9OP1MwWUMqFzMzTv5XhImGpf3FjOkEc3HhPw0KmGOEp5OWANwpBApj
	 k4kunKNlS53vw8cql6ykgrl5O7uMGDt6eSrRniDLcxUd2Mx39ZxlA2765zPhKsU1kS/hh
	 SDqBz6q7LHHl0nBX4jrGeFhHnayH0HeCt1AMAuF6ZvmaDpIt1pjaCJBt/Us/VG2TmnDWK
	 kM2citBxHoyOAnpXqoS13pGbippLbRJvtJO/Prdy+ZUCw5tdxMLtW4JOySVswSlKUcuc+
	 qypKW6hbgBUml+rDQ9rDX3JWFuB/ViFW3HgYf4ROrWyXgZAIOo1Rc2nK7ZznJpOsLKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=orejW7oB1Po+j0QnFsKNiScz0i6/lpoRApPRWqsi/RM=;
	b=XUl9zNQM5FlCWWYbo5Z1RcDr88QVMeRxNJxXyvc9aCQ0NQXn8kUEW2sJPouAxUXepMvv
	 tIDrUiXfva2dfMUZDlWCHl0pq0lHRwY3aldLsoWvvN8F28EVQS2qUQaW1ny7sJ6NBtren
	 8MpH9GD+bGgyNuLX689gnpzOtxj60a6tSLJFcMGwHtH5w4RhuQ4TsEANf3B4drVmo96WP
	 Qa64TGbap5Gdyjs26AgDInop2P3iidzMrhiv0slE6kqy0/xuVPSiLTZfA4by+xa/ge/MC
	 nZeQCyrxMgRhWRrbqUGRtco0B/KPFg5jioo6G/SPEvz62brHbQX93Zxd6+4sl3c7oIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LM85Sp5K;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B76E606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 20:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B76E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LM85Sp5K
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so862079241.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 12:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849909; x=1797454709; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=orejW7oB1Po+j0QnFsKNiScz0i6/lpoRApPRWqsi/RM=;
        b=LM85Sp5K1koEItHdd9R8uskICUz+YZhG/cmIEljGU37jUkQmM944x+i4lfjdIGZ5Q0
         noncnatZOfMPkYNMDGdsoZho922xt4N52mB6PIaktu02YkFf7S8zkFI4Oiom7r0831BZ
         KGH0jkMTsxnjEHg8HPEzJ7/IQHkqQAc8CaSWs1NHyJgcTLldr118bQmHpRj5RxsF/Wur
         J3wQVQYELi2umTaROofEXVY4kr++TmNiHKbklB1bolhjzI1QYWqfJ6Ft1WICM1S56IA0
         0AewrL3yqnb7sasnU1PGDaMiPWntzUhWHC9cHtK+pv5hNk1l1R1ClonTrikzUlHvzncL
         gKUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849909; x=1797454709;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=orejW7oB1Po+j0QnFsKNiScz0i6/lpoRApPRWqsi/RM=;
        b=qL/OJc7aL0XejNSKiWKxtT/lyBlbZyhHU19R7rw6/XBzRNn/t2q2IUr13bOkuGZMVt
         dw42z0mMmLYpw+QyoKZtJYy2iXUyRZXy1XgVxsfrn4z87D8SDj2rnnOlpIPWHAK4bfXO
         FRf8q/p3Q92I+IcmKH7w7c5eK5Y9HObQm/RPDT6De77qTAyllRzhQ0SfF2gxdrI8Ps56
         lc+PAC7tSywverBqnl715gH8Mouyrr8zZzuGofzQ1Bo5XzTEbiGFNAf24aRBmhPkDksj
         NSfnI76wnCuAqDSw5nwf0grksA1Xa072ojY8dT80NNLsKo24DQKE05bhRQEwal+7fRMQ
         iZFQ==
X-Forwarded-Encrypted: i=1; AL+hErFq2Px6kqrhC1t8JyvmWXX5/Jn7dxSnNIaJqGJxSzdq1PeUJYtgDEXPrnV7svsMsC3r5w4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq2CXZqDV3rEsyJMOguTyaP0wkGluAA6egrjGzxzV/FAFTMpnt
	I4l7ZKsFk1YA3HIxcJBv7nkVoY1nry9JfOozuhSDUpYHQiJfNGUiquVP
X-Gm-Gg: AZFdTZdp+dH4+16f4bd3gcevOkFmwKrnit2ve8RDIiJVIZV22dljokpmwmDGKE6l1vZ
	ZwbOStvb/nWUtL3UWSmwmT5T4ncWrq98CLflvfBuTVRsj5d6AVz92d3c63fy3DZccbk5k5dxSjO
	vfY2cYi7k2RvOODXVvSiKmhkOelgKJe7I4v/S3Rm5il32RhYs7dVCfyXPnLud5LkyG3um44ynDM
	zeGqIThjmrFGPThWMK6UC6Dplen0VrMNLEpr/ZNxhUMJO4VhTFQVHQJSSqthNXWlU/Nqh6dspXi
	9AOqSjyWJQygSL2bn4s0653HSRellvbubKzqzlOGBlv5evcc1jZFUU8x2D16U6jlAYyHBrVCrFz
	nBChgAAOlAkOWXwhUHwGHq9KEImYQ7mvM3MmVl+HuvoBYw8FyWDSMljt+fMGSHz7kmENDVeSpxN
	k++Ez7P6ncMFSLdwmjOpLnpoPGLLhBhUk3kyq3uwbI9nvDLnFpnv6kscMTByHvJeDfLb8zMXGb7
	5K6xc0BBMUtzgV0/UxJxDdoFQXH2IjYiRMGYwOZFOpPEuWhCZPOGiuw9VbyuU6DLW6mRMHDwtfm
	tX8Sy0zQ+EiIJ3BKbPvmLesDKhlIUnlOWTraDYUEDECq1k+9vHqJi6XT8G845KnNIK5IYI6YegA
	km6ydk4MxBlpVV/hYfSmCOfwoHp+Kx0Y3y2lCET3K/vZVpoO6JecFlKg=
X-Received: by 2002:a05:6102:290f:b0:7c3:1395:a090 with SMTP id ada2fe7eead31-7db48f3fbedmr1892268137.6.1796849908729;
        Wed, 09 Dec 2026 12:58:28 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1373840137.5.2026.12.09.12.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:58:28 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:58:25 -0800
Message-Id: <DNGI4R53FFM2.1BMZJM7HYMONU@gmail.com>
Subject: Re: [PATCH bpf-next] bpf: Do not trust the skb of
 tp_btf/qdisc_enqueue
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Sanghyun Park" <sanghyun.park.cnu@gmail.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, <bpf@vger.kernel.org>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David S. Miller" <davem@davemloft.net>, "Cong
 Wang" <cong.wang@bytedance.com>, "Qitao Xu" <qitao.xu@bytedance.com>
In-Reply-To: <20261209084001.4075815-2-sanghyun.park.cnu@gmail.com>
References: <20261209084001.4075815-2-sanghyun.park.cnu@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 12:40 AM Sanghyun Park <sanghyun.park.cnu@gmail.com> wrote:
> A qdisc enqueue callback takes ownership of the skb. It may consume the
> original skb and still return NET_XMIT_SUCCESS. dev_qdisc_enqueue() then
> passes the same pointer to the qdisc_enqueue tracepoint.

Pls fix other tracepoints and the comment in one patch.

diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 3597ba1..11ba6ae 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -7501,6 +7501,12 @@ static const struct bpf_raw_tp_null_args raw_tp_null_args[] = {
 	{ "neigh_update", 0x10 },
 	/* snd_firewire_lib */
 	{ "amdtp_packet", 0x100 },
+	/* These fire after a callback that can free the argument */
+	{ "qdisc_enqueue", 0x400 },
+	{ "net_dev_xmit", 0x4 },
+	{ "workqueue_execute_end", 0x4 },
+	{ "timer_expire_exit", 0x4 },
+	{ "hrtimer_expire_exit", 0x4 },
 };
 
 u64 btf_raw_tp_null_mask(const struct bpf_prog *prog)
@@ -7714,7 +7720,7 @@ bool btf_ctx_access(int off, int size, enum bpf_access_type type,
 			/* Is the current arg IS_ERR? */
 			if (raw_tp_null_args[i].mask & (0x2ULL << (arg * 4)))
 				ptr_err_raw_tp = true;
-			/* It can be NULL, and programs that do not check it have to load */
+			/* It can be NULL or freed, and programs that read it have to load */
 			if (raw_tp_null_args[i].mask & (0x4ULL << (arg * 4)))
 				info->reg_type = PTR_TO_BTF_ID | PTR_UNTRUSTED;
 			break;

pw-bot: cr
