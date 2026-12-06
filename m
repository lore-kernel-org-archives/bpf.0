Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592480;
	b=EBjh0JElMDkRGsSIBArZEm55/kdup/uRC2FvXm3YSuVW2f0HV+LS4DKnuDK66cFkhVVj
	 FDM2ksR6M5Ql3dUh1wd/mdYG806j9EqjZRGcQd1ZxgUBhYLhj8VNsFuFGR12q/VZU85iC
	 Ujf81Qk84dY99MiIya5jvTDm9Zv5MVn93orMNHuL48ZcLBI8CFbpFCgQHsqDA2CHta/nm
	 zo8JGTYxcQ8i6nNzqTl+ObTcxOaXjkReL807YCDyGPYmhdw//EZmQYWqPwL9oomQEIJC0
	 EiI7OjSQ2HpVYVaRa77bmqrnKFaSP0fWdtA0wutf4jdAvZtoUB7YghrfwFSYOta5pfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=JDo4nkjjZRpBkyUtF/SbmKj5+rxS8lv13rLut3MRsuU=;
	b=n+COVFYJY8eqQV4TEmYFdqJJ4WWbdQq1+wSeqQkQaYuBKlCDsKkJO7z/K2we2qtd2zUp
	 0ckBevgC1cOaugofIsMLBr+hyrJhcTzlwf9CTNIh0DwHemG28ImyYalh9zpgYXDio+d+l
	 KrKE+HRZs8l1/2ZjcsdXAfDyaWE9V+Hb/WCWQYbQYxhZXc63zIyFJE4vuNGGjpHSliY3w
	 jTCy5UtD/oMNCkmQyGzGxOSN1wxOMVhZZp69wCYd8WUI0P1EGyxE2Z17U93r1wzy0uhVZ
	 y8z8iSKWhagLqXKwqzS60WHbkQTxlUua1xa7hWkJl4DkOrHPJLNJK7jytDMmHIjfj0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZV5b71RK;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E6E7606A322
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 21:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E6E7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZV5b71RK
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1054124a91.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 13:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796592479; x=1797197279; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JDo4nkjjZRpBkyUtF/SbmKj5+rxS8lv13rLut3MRsuU=;
        b=ZV5b71RKClT8H0qiLgkzdXqxW4CZGeudre+V20XXU25WWvw7Lc1JEPJVEzsQXR4pbE
         I1zARY+8V2tqCZXuCV7S7Jvh2A53gc+h6uJ8FWloexYU/EN5Y2cIZA7e9s03FOBDxUsY
         iG6E7vG+z1nJ7m+L7USJ4u40t+7+nFmUPH+vOd6Q4hamLhmpOcBJHA38Kv0o2yXkL4BM
         BQmp/8w9Lhqr6EypJRVdfd7phCWNROVmVa/3a3CXcfYmVntnBP7c89s4oSvsv4r9oGeL
         vK1/rl5ELCqVHE+rTXbh6OnCFqMIGLgGoTI1pOhXYb8suDHSf5ua/yhVm+AYixAnplXp
         qyFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592479; x=1797197279;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JDo4nkjjZRpBkyUtF/SbmKj5+rxS8lv13rLut3MRsuU=;
        b=IEihK1vXqqk03DoHfFJ93Lf9cLoKKYOz6L51RURU34909fFsSLLC7D5JsrZLI+Q/Y/
         kmHNu5r6l7xE1Z9hoR8vs8AgE/Wf+1MAnFFOgk6e8olUd+qY59Wjp04mjboKViY93qUz
         kY0Y8EmlgzFMQRSMgWzz2X1JZvV+5a9kXYu5bHydMB6BUnCPAEgau9XkUmNceG6ZQSwX
         KWuh024pNrCTj3y+6cnVjI7NDDAbA5wictILLiZ6z6pWaAcUT/cdSIYPIqnX8C9lJhxt
         hkWWTdEIj/9ejMkjzXNuu0HQbSAHHEtRiKPMHbntafV6j/QqiDOsu7inlZ2kM41SY4zN
         FoeA==
X-Gm-Message-State: AB4q+uG3j9k+TjQndwWs6MBRp28lf0jEB2fv0oBoqWq3z+IyEQe+Y+GA
	bKnZ4rRayNtqYbSrANKvPAekJBuFVER3HTAiPsZ5sgT52S6gmvqnujf2
X-Gm-Gg: AZFdTZcDD/4WxcBtMuktyVFBICnPoOpqyzHLF2XIzfOWOJ+nD/kbFkger31ERDeVCQz
	HoVmpp9uzENv69wxhbK25LKhKkejX0T6UU1TXF3Jc4+shIQjfrIoqKQYs1kTG4rcEvHXJqgbC+c
	B83jGiufpOMzCffUmHhaZuOhrVG0MnzSB5IBqf32YXV0Bv0VUNWorAc9XVkKzgUwrxiGuG+gPSy
	+BN/Yc09gkNtkUlH2QjLRGRJGF/tQOB3xphtm5sqctytFwtI4+ZK5bfoFwC1u04yzHMYZg77raw
	7LRB1wZOrhhor2ex7hQyXDtcYmigFS+oBwD7ggadweAmUAmJzL/mmVTVCVFHWEYo9FBfVMhtGuh
	DGyv+GoJcGG6GPnBUwvYAkMHAupEW/VI70BBf0gZw9Xgxd0UFHB5GBNluqX1FnNc3KSAUuslCjn
	2jVIXvNABsi6/xnmrDY9Xehja5ghS8YNCLAFMPJK9MLFAwul9SjszSuAxtUv579cN/j28YFdF9L
	eB8IxYKCPfTzWmTsAsfOJfcrQL7Xwj6ZHjR0UHk0dETR78WMCPv6xl1RHWyJGoeckUtonVYJ3G6
	z0vpiskooyNta5MYS+9addtcCnu0p7WRXWj+3UUdz29O+fE1Au6WgHhdHGKz1BHsbqVyWXcWi8O
	FaDPwOCUzzRoxCMOwOcZe6hlfovNGpAK9VA==
X-Received: by 2002:a17:90b:4990:b0:3b1:4018:bfdd with SMTP id 98e67ed59e1d1-3b5e053a18amr6717109a91.7.1796592479181;
        Sun, 06 Dec 2026 13:27:59 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660719esm5805041a91.1.2026.12.06.13.27.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 13:27:58 -0800 (PST)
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
Date: Sun, 06 Dec 2026 21:27:58 +0000
Message-Id: <DNDYVQI3Z4Z1.AUFZATNHSSUN@gmail.com>
Cc: <bpf@vger.kernel.org>, <varunrmallya@gmail.com>, <kc@kcsrk.info>,
 <ngs@cse.iitm.ac.in>, <ast@kernel.org>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <eddyz87@gmail.com>, <yonghong.song@linux.dev>,
 <memxor@gmail.com>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: bpf: tail-call targets bypass max_ctx_offset checks (OOB read,
 KASAN splats)
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Pragyansh Chaturvedi" <r41k0u@ubuntu.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <axPUDKyHAFXUXdp_@x1c> <DNCZG0FYOXH5.QSJMLYZN0LS2@gmail.com>
 <CA+UVXwRFb=A5mKiEypZO=yy0hbY30Mo+v=_xUA1yozjj-sxkgA@mail.gmail.com>
In-Reply-To: <CA+UVXwRFb=A5mKiEypZO=yy0hbY30Mo+v=_xUA1yozjj-sxkgA@mail.gmail.com>

On Sun Dec 6, 2026 at 10:48 AM UTC, Pragyansh Chaturvedi wrote:
> Hi, yes. The attached files are not patches, they are the bug
> reproducers. The patches have been sent as replies to the first mail.
> Lore link: https://lore.kernel.org/bpf/axPUDKyHAFXUXdp_@x1c/T/#m9d34e66b8=
51bfcdc1510bd57f054b404089fd516

Pls do not top post.

rebase and resend properly.
