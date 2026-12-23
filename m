Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987510;
	b=HpMzP/qBDgpeGrV9pcesnmZWyg7QRayLukQDEezzG7gMs5yTXMa5cgq79XyAYBrLk3qA
	 jPX7wopLt8xs6hUPznvb9ud8544HVeb19pAxmdp96xMlSizxc5gWaUUrtQ9LpOVKnnxcj
	 nYJUDDWQekAzsklS1uBpoGVj46AKbkHBYvuBqRgP6PYgXu5f3r1gZNrk+pxn5SYhyo/zY
	 n7F2Dd0PoH41T30dXsC4x8t/8OX/R5obWjP7D/4ksjUyVN2cvBLuxwim/UJTKZsQv5Pgc
	 H+JK9p8SboNp5tiPcjO1pG0HzpBIjNRs2dvVdqtV2kRWR1//5ZR3kvnhKZ86stJ/HEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To;
	bh=bgn+ejXuohPLRMtysYDrN6U+t7kp8LPsiPerQYPaZlw=;
	b=Wpcy2rew+or7qEn0w2yUejyq0zM82i6SlyUvuAWY0bMdmH2vn/+faSm9+ah8PVSNohRY
	 aWxnXtr33E7VwyMVxbMY3NAQzvBTsjDuDflrTnu7pqDUIm0HRObhKaKGM6ZFrg4rfTOGQ
	 n21d5fyyXJ8ey+HyKZvRxP8Jh8MGwgpDK66Ibx5iHgjuerUvdGDDr06V95EEWLwRbEef/
	 l8rlwHs/gxf3qsMeVy1Z79wgqRqr3FrCoKkMFCGEinIS4j+UTw3MZf2bXyMZq2SSomaQ0
	 YV8DWFVYFhDxELe7WfORR4gXWoQkHr80XAV0O29sEeJmO7eXgmTW/sANOfZ2MOPt7xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4PCK6AL;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A27606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 00:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4PCK6AL
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9a36679832cso580144241.3
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 16:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797987509; x=1798592309; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bgn+ejXuohPLRMtysYDrN6U+t7kp8LPsiPerQYPaZlw=;
        b=h4PCK6ALfWJscqisiTdz274lpZN4uj0b1L3BznnXMgU1PesTgAQ85V0JaF478lKRPT
         n/Mozk4trXr0kLm0aRsC+fiJ30lWiE5uPcecvjKV/3Xqq/UCBfac0kfyDa23z6DBpyYs
         L5XQyRgVYO6zi68Jrxs0U3lpXy178vKYxNNTGHZbHGEBw9igAG3IpWIU3A+SaOZGCmB9
         HsG6vOHMkwlB6fwrwj4QcjGa6lOZxBuOkfvqAITM1mT06mGestbBN5jRqXVLP1iNULM5
         de9QkAE0g8xuvEtF0tyTQZw8T1u73ohr+COB1bY3urBCcTG5gtOvTZ6YYqCU1y7odyYK
         CyvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987509; x=1798592309;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bgn+ejXuohPLRMtysYDrN6U+t7kp8LPsiPerQYPaZlw=;
        b=Y2N2hfhbhfq5eoZiLeVxU9IJTMWAh5dKp/rHwWDqE24IwLLSnu6Rns1BokyFPfzikv
         N+ZxN+ugQSqRpDhp+sGDYjNVg7o6LPfSyR/0P+yhr4MucxoGDAvVFnx+RUo7vJvy22j5
         HkXXLSxbj63aLUGCmbWVNXqRV4cmOU7NouX4YTV9goj6JJtv8KmTz+6zz7LqkWJk45fv
         +3ALmtUXC1/7Lz0TKzd+mhI1YL/eBICD28mGc/mpYIAjZG8zLQbWl0OpaDr9QAS8Kg4R
         Nrkd/jXYoZdRdESzE6r+C7GnEzxlwWOURslaWzgFy8lfZRpj252gZj0fuxFm6vAk0DlR
         8tAg==
X-Gm-Message-State: AB4q+uFG2CeqMQY1s0wGP7mYsvuczhYMNJLbPG8zPCnud7volMaMFeNR
	JHImnvgvo6Yv8ptIxVHFNCbwgsesIB4ND/lxpImURWjiNh+zO1LqebHc
X-Gm-Gg: AZFdTZfDyjDZsN9+jdENFV2oIcUArEZiGnEfG9uWv94UKh3wak8DH1dpJq/XNtHiJly
	8CcjiF2NF+R7+OA32jE409iv+JwoHec0Oj14MdnLFqLRvdnli+YG8kFq9gg9UJnnvKJUy7uJ6Ns
	3V1ZrxYOHLu6KENVE7alZobl8T8JiW5DAHwfVcCn/+H7ONIJXmoZTPFJWp+malb9+zSRWxpxRru
	d9z9ePuNSExDJ1lMEQPX/l9x+XaTp7B9gLm70y/8mg5RHbkmBOs9bRw/AuapFbeTAz6ke7q4AOs
	+lJ0yki8Hbk5FfqLVHmEOUubERrEwYr18OqOVJ6eVgwIybdJ9jibQnHKSVegvSBlzdjNy3n1ZUr
	aCG3oVV5R4T2hh1+pAVMLMunlgTIE036k+iDuxtawTsvc5b0deNU73+d3T60BUvUrAUg/z9KGEV
	R/waCIGkmsh41pqIQamgRDZHEgTsHNvRkJN0ab7XYUuhKwcUlPhGtymEoEgmqi84x8/643n/dwz
	mxOfASTF4qZuTbeb4AT5Kh72zksDxjl0KkXXU3wWFIla5flV2x9LSwO5saVENdYGa2hWcRD4I3q
	ufVU2PuK1p7D0+nFi9AEQ99Vn/DvaBWQYc5s9UEFh/jSP5mISq/9mGME+nwyDhD0sytd/20YKNN
	75Fj1Xi4pmek+LFfAMquRZRva7kptIdMlDLSZ1+8R49yWRHsTjGHAC0WnkW/NvzXSmdnrQNx7HA
	==
X-Received: by 2002:a05:6102:1624:b0:7dd:abac:a0cb with SMTP id ada2fe7eead31-7ddc0036223mr1698483137.8.1797987508639;
        Tue, 22 Dec 2026 16:58:28 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a363279e59sm2754543241.12.2026.12.22.16.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:58:27 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:58:24 -0800
Message-Id: <DNRPDKLZUVEU.OPJVUYXC1SK@gmail.com>
To: "Swarn Priya" <priya13swarn@gmail.com>
Cc: <bpf@vger.kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <martin.lau@linux.dev>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>,
 <john.fastabend@gmail.com>, <sdf@fomichev.me>, <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 0/2] bpf: Keep spilled scalars over a stack
 write at a variable offset
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261222230743.19188-1-priya13swarn@gmail.com>
 <DNROZXXLUD8H.2CEL9VIWKUN2J@gmail.com>
 <CALwH25SEqOdiACEbnUQ0vtf_G3CLQuienhPow00VK6DHY+L5hg@mail.gmail.com>
In-Reply-To: <CALwH25SEqOdiACEbnUQ0vtf_G3CLQuienhPow00VK6DHY+L5hg@mail.gmail.com>

On Tue Dec 22, 2026 at 4:52 PM PST, Swarn Priya wrote:
> Thanks Alexie, Agreed. Real programs don't need it and the mask is an eas=
y
> fix. I will drop this patch.

Pls don't top post.
Teach your bot manners.
