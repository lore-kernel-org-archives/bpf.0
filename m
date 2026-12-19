Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656045;
	b=g5mB+2B5GTWat1IEzF9Ked/mj5TLnne16oCLW+k9M/q8HP9athm830Z/rNNhv0Gk65d3
	 ymoTsgbVZF0+ZE8Z1UiXHCqxbL3E5hlSu9PDx0EkXFXTF46EvShZEUW+ohuy4vZBD4Mjf
	 ckYoL62QW03wZvFxOAe1eLOwji2ncY0MishGJJirEdVF2eSs31kqE3OSW3+IxIjTDefdt
	 7N0Bxh8uuYIsMawUHx9NRE9Tly2fcMCHyB8knSQ/nrsLAowcamK4+mszjtcWr61QPkBhf
	 TASgipeL4Jp8aOcOs+VXp2cPgwwtbUFyF+G1TARjsg0xLXfwXIZEJZjX9k0R414+Hmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=WZmPkvw8bI3HBYgdcjpoliqA+h4vEOn61UHW1DP89jw=;
	b=EqpOlQ/b02mrdtWEN5oXl2zp6o6DBCiFF4KB3Ts2d20C6xoDspIWKDFaoH1xo2cjZw8G
	 RTlJJfEPccL3lA1GR+mBOGy3Hm9uFpD75FkpWknMA/wqHSJnVZRbFStjop349OD/ms/dA
	 OHQ7fEUDnwgGoEBRO4eRX1PZl7yXo/p5+VMRAKauGrFSSgHgJDb+59E5uPmoEmTgKBwAu
	 KcW7z5vunVY4TJPKxaH688ybicwcDBmg5ENjYnOV1BOsxtK+5wfslkusROxQHg9+N+z1Z
	 zsj/YP3bd4pAMQ4ofFW3vnU3dzsZsM7wXaktoxHHsUXsyDczBlvh03eMc0rbdGWfmJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VL3jTF3P;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23102606A32D
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 04:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23102606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VL3jTF3P
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7db2122e74dso1497984137.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797656044; x=1798260844; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WZmPkvw8bI3HBYgdcjpoliqA+h4vEOn61UHW1DP89jw=;
        b=VL3jTF3POkN/6ggSZvtpc4k2UbIY3HUOObyQQMtnoLkhbP5Jfjl/8D13SlGtka5CDb
         s2Ivnc+dxlJGmp6iYOVOVMg9/i9g2z2R2IP0YOTRbURubhWsH35ZYPqZ068r/MGwo8ix
         n/JtmDY+YNd/35IYyzYgxMGoni2hXLdlgoh9M7IWCA3Nzy4BlZUVIdbjnk0VwGUGF8do
         x5AsQBTCo1Wh2bsyZYvjJnIVkydu76QgTNizP30r3UTZa0mNP3dtJfKotnTIhrlXhNiK
         rcJPM7CTi3gi/7U0JHnu7fFkB/8zVm53Pgs6aZoczt39r2Zbf9QPp7GBx489U+sppZh8
         t9sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797656044; x=1798260844;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WZmPkvw8bI3HBYgdcjpoliqA+h4vEOn61UHW1DP89jw=;
        b=SnKjDf9uy33LULsXGa8PIC+V6lsmbauNAjJo5AFSy3BWvq5zCqP7Z6pcNWQBi75Mfe
         L2xy2YF+8PXQnsAB3XOSBg0tazB6HZHu6r8GropFi4I+trsvVp+9eXi2hbK7AXJMz1TG
         J2nCxuBSKHvuHeo+Bb+e1WaXsCDpayT8oMhQISUJv7iFbpw9qDtMO1TJLjMimnh4CyA7
         rdQsmJDPI06icZwEYD/DEL3Ufm2ymlcwmT89Vo9vez5l+5Ms5pPE/EkbUsc4rOUubOFc
         fVJ0n+wWRLa5f1kYF7drHtVtmodBvlAaqP24hlGPqqMpJtbrU6yg2cZgENb95Q1iRkVn
         HUJA==
X-Forwarded-Encrypted: i=1; AL+hErGIw81OjVVWM8iKJwH6JMDSI/S+d/byxqyCNVwXwaMAzVZ82YfozASqONexxLPn0jJ6h7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLCPE9led12jmI9pUgICi2Ps65j28zOICaGmBXmG7nnQt969Uo
	0RHCMfQjhTNlNpSphjvm+V6SP73/M/ZTHoIHUcIW8/0qiDWrsovbZSfd
X-Gm-Gg: AZFdTZfkkylU8tQwqREPExp/55/VI1rZ+PmIT78uRJK3mVBv1qb56uHeOTS2SWvVR8E
	Lf64r+VsknyIfYJ6XY25vPuLo6rnwcgryQHgMlL840xclNl2IldIss/659HNiKcxghhkGf2tQMQ
	PAbK8Y8a3EbpNtdavllzn/P5KLnn+Wy1csXXciVUsWomkvIDBPGoga1Lag4a41zTTN+pN/L80Zu
	Itk2eoReFiQNMl1GYZY8ZKwlTzskRpmlG3k8J0pP1A+4OG06rwh3G6yqzhmTpUGfpFYR1zW0vox
	VWu8p59r1wgJub0qGhKsCz03LXxBpdCAbBHUMuLQjfiVY7mJF1dDLSQHM4gtmnowwXzTUubvDgt
	kmtuYHkdil4oWNQZJKblejzzvSs2krKiWrXZWIpCFR6qYTJoprdKVSTkKjdGFe6ix2mEU6MqPOX
	nmpfAjvlzhkYCiVdWkLnvaJ58Agf4X270jy7Ot957F7e5iA5Fc8JkkO6Nzrlr/KG+qztsNfdGDm
	Z1A8z4gUzTsv90sRtBVwxzpReVJWpaawREA6WB6/bq0C3N4sHjdl1ntwQqq+XL1tG8xJQjNk3hc
	LfL/GdC/Sj1Eqr0v+hP3s4xkbwxlpIvA31E4Iuc5KXwDusXcCsogzYLNXOeh4GQMAYoDhHFAc8S
	HwtYX2VxFvb0oXxakEbbM3WTPh95zE7OpTug+fC+a8Wz1SHoabkVBVgg=
X-Received: by 2002:a05:6102:f85:b0:7db:1b97:24b7 with SMTP id ada2fe7eead31-7dd930b70f0mr106499137.36.1797656044087;
        Fri, 18 Dec 2026 20:54:04 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359267fe0sm198870241.11.2026.12.18.20.54.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:54:03 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 20:54:01 -0800
Message-Id: <DNOFVSSXPOK0.2YL4JD600P5OT@gmail.com>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Samuel Wu" <wusamuel@google.com>,
 "Shuah Khan" <shuah@kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <tweek@google.com>
Subject: Re: [PATCH bpf-next v3 0/3] libbpf: Load objects with weak typed
 ksyms on kernels without BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <gg@condado.dev>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev>
In-Reply-To: <20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev>

On Wed Dec 9, 2026 at 4:24 AM PST, Geyslan Greg=C3=B3rio via B4 Relay wrote=
:
> A program can declare a kfunc __weak, test it with bpf_ksym_exists() and
> call it only where it exists. On a kernel built without
> CONFIG_DEBUG_INFO_BTF this fails: any typed ksym makes libbpf load
> vmlinux BTF, and the object load fails with -ESRCH even when every
> typed ksym is weak. We hit this with bpf_preempt_disable() and
> bpf_preempt_enable(), declared weak in a tracing program that also runs
> on Ubuntu 20.04 kernels older than 5.4.0-92, which have no BTF.

Sorry. I have to take back what I said earlier.
No fixes to libbpf for old kernels like this.
You have to upgrade.

pw-bot: cr
