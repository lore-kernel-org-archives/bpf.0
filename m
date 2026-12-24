Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076043;
	b=yqHJRNuGM46YSn2GiJTpwE4IZCzUEfH+aO4vSFW/TsCa/JcCI66o27UFYDEgWOQpha9/
	 RS8czPDPr6Tmta57uR46nT2fndIn5Hd4ZjbMRo7Q0IHs73yFetAL87dV8Oejiv+4OUNNP
	 4UEz02gf5zoKEaBnCMmtUolMn9P4imBbJUX++m2wy/56tU1rHuxo7OMUO2juTyCDjjQkO
	 KhmiKOmEww+muoIl1UAwKiBkEy63qklkTDR+aqTdlft13Wl6XKBhI8t4Og1HGSCKFN/MA
	 O64n9OO5kOi9F9ngx6O6Aj0E1ZmC8EQaFDVSiHbSm1uxAt7eYhVFZxv53+XptBRPxhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=5QduxqPqiVbp1Rj31xpY8MAaglLSvC2N6ak3dZ4odmM=;
	b=OsAWsT57XgtCQHTcyMPliSVjJFbHGJqeV0GsM8h2NyTVDa7DFcb8sN5faiVeifXzMbPo
	 m//4d7ZVc3/3BvU3Q2uNPZnnuJNsGNWSDb1lx/3pqb/JQ194z5Uk+WPa/aJWXvzP1Yd2b
	 XnVw1cytTBcTRJugILF8TtSN/cgYKdZkjEY8550wuCMkDloJl0RX1o3PEKOEbyfCkkw1E
	 inEqsBiraZXHbJb9ZQcqxvfRk6IXJ6vvwXLcI4da8u4n0gewtXsurfmnuaVf95F2KEglJ
	 2STnqTPXLvyoGrBnZfBq2zH52tUmNscfJb3cHtUvRc1JFlbBshH48sKk8+CIHy5r8NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldzkZjf0;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48614606A31F
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 01:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48614606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ldzkZjf0
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7dd8fd40c89so700946137.2
        for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 17:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076042; x=1798680842; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5QduxqPqiVbp1Rj31xpY8MAaglLSvC2N6ak3dZ4odmM=;
        b=ldzkZjf0h98Ul3B+Jo4fV4ntxddDaEWJGoXYJ0JZLcuPvVad8GSpxvPWZQBEfo1vyw
         IhhIz/rXvfqd1LH5bXYJ77+JlPYILacKiSvHbJbDi6vm8OKEN0amboASNeYevdLdBruN
         fTPSpvTsWk+Hi//f48cnzPMADBfzUBqbpBWeRa/ftse7gtNajn67oaupHgpC2NhDEFf3
         GpZ60X20kvFLoaGDj60edNx5jklvfinDxjg8UE7aCCRd4lbAcKu6/nAR/gCDgRPrWvRI
         gV/JvUYgDnjbErpOxx189G/ova1GBHzQ/qJd8OkmF67V5CRQ8bYogE7Wk+ge72MhEWuh
         SrDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076042; x=1798680842;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5QduxqPqiVbp1Rj31xpY8MAaglLSvC2N6ak3dZ4odmM=;
        b=YGebGGaFftax0qDlI3XlGPtow9TJHScZ26rU2DPLOIKvVbtiMltbZQV7Qpdi3yGhqp
         /Fs2m7bHrAQTRuTLzYShKfGbNhz7HxJ9bHGXnHSN3Ta/XUXWtSE83eFdBvzS4vvTcqIV
         4Ec1QgZpaFGFIjetVLx85B7KRTxbZ78SyPMuY+Kd29G9qpOhKpoD7oHv6G0/3nhqK5mR
         GLaNhkg9yJWh6wlvYPU7Kr7V7YSzIm/DYJM5bGc7yh2bN7V7m++Gm9Hkr49zYqqp5AfD
         Wi6Dv0qLCBO+DM7n3IZ0usQ6aRWFamM8Haju8IMBQPhXxZ7E9CvJVkd03oQHfQu4jw2u
         azfQ==
X-Forwarded-Encrypted: i=1; AL+hErGw4Y0o4hH7pTjo/teVuXF+s8C/HcsgD9NsGsIwy3oi/R+f4cci5G1S4nyvLhLFUs+tXhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3O9Fl13ZTaGEpLAsc6RQohfFFdd88UKTnf6P7Jp6tZD1rdFmK
	Oh19IBr3LJs1mct1jcXWUjShLL+j1to613lsOczoM6nuoEts3QUJWLm/
X-Gm-Gg: AZFdTZcm4rKvaWhKBsM6CBr7s5MiBjm+jMbMqcm8QM2oOpOovxo5gFn3kuJsqDpPn2J
	cbT1mxObPG9VeLlHFrlIfwbUbdEMm7LSBK8incPUUwcPV1P3Tgq458wrU9IQRqI1apZFx5vYLnQ
	d6lOitHNyeELyXmtQycD3qbfhjmVsDvJBh3AnY4OdDrsdgjwua1Cet3luHn+U4/yyydv1/1ZjIO
	ZlxxfvPsw1EK8NkXODpPZ+eWOXPcSjZFt+pSEiRmHp9fUsUQ/YGWdMpnrmRcOle/DUqyBPygGLA
	hm/28zwgljUQAPj43ahsa+TVmpLc338/JduKi5MqvzQfPIx6FQCIQyxILi4I236lzHSW8Kb5ZLe
	p5+/cK4Cb19hx7XIlML/ZCYn2vJO/Svrpg8xzPhPxZ2YcKsxBbxFPBR/ZkQZ2bk/JRpIXZWyfuS
	Eh1N8Fjo2sSEqd4VQblX7XMRFPC+FPqSM74QljH/5o4jQ4rN/uKGCU6PDSmfdXD9vI+dAYtRteF
	ebEO9SeIX4Pp+aKhVyi+orEj+Jk6+j+t3geL7RoLgTyThtJBnIEdg1rNfXoTOVIHZJgux2tsjjE
	unZ4NLadAR2bR/nnyPjsHhAh1Iehdeq9OFP7uXWEKwEMXm7mCyEro0ULEMGpnj9+IM1xRuMfK6F
	9Br8hIviWbJKw2sedfMhNiFJl4pcNRqJD6OuGYulrf8k+Z90A9Y7UJWjQh3rspPF5/ULj/dSX3w
	==
X-Received: by 2002:a05:6102:80a3:b0:7db:2005:4c24 with SMTP id ada2fe7eead31-7ddc00ab07emr2405431137.34.1798076042069;
        Wed, 23 Dec 2026 17:34:02 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359267fd4sm3590406241.10.2026.12.23.17.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:34:00 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 17:33:58 -0800
Message-Id: <DNSKRCMK148G.2Q56HUHU574ZU@gmail.com>
Cc: <sched-ext@lists.linux.dev>, "David Vernet" <void@manifault.com>,
 "Andrea Righi" <arighi@nvidia.com>, "Changwoo Min" <changwoo@igalia.com>,
 "Ching-Chun Huang" <jserv@ccns.ncku.edu.tw>, "Chia-Ping Tsai"
 <chia7712@gmail.com>, <yphbchou0911@gmail.com>, <bpf@vger.kernel.org>,
 <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <ihor.solodrai@linux.dev>, <jpiecuch@google.com>
Subject: Re: [PATCH sched_ext/for-7.5-fixes] selftests/sched_ext: Fix
 sub_caps_kfunc failure
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Tejun Heo" <tj@kernel.org>, "Cheng-Yang Chou"
 <cheng-yang.chou@linux.dev>
In-Reply-To: <50d3166d0deb27373a2bc60394e0eba6@kernel.org>
References: <20261223122046.11075-1-cheng-yang.chou@linux.dev> <50d3166d0deb27373a2bc60394e0eba6@kernel.org>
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

On Wed, Dec 23, 2026 at 03:43 PM Tejun Heo <tj@kernel.org> wrote:
> Acked-by: Tejun Heo <tj@kernel.org>
>
> The sched_ext tree doesn't have 222a47a64742 yet and, without it, libbpf
> resolves scx_bpf_reenqueue_local___v2() to the old
> scx_bpf_reenqueue_local(), so I agree that this should go through the bpf
> tree.

Cheng-Yang,
your patch didn't reach bpf@vger, so it's not in patchwork.
Pls resend it there as [PATCH bpf] with Tejun's ack.
