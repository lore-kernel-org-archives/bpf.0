Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458898;
	b=kODKiYcvtoePT7tLEsVlkZQTKX8GVgYIzpkFu/3W7mt1KhiZrvp7o7mqO9HGf+aGdixd
	 g00M2woXvt8tVY5TKD58CAS3aA/LgTuNVW0FDerUcHxnWODCXTNOp0JKxdgsOiN2ScHbK
	 E3OAuwzw83FO3TrJlatOkY4xmOPQsxW1ixz22VJv0miDI8KzXUOiTr8Sh6pOc82TtGnj8
	 MtL0RZ2UNiGVXJFiqdKhAA2SCFdzcKI31xGgbGHPLImB1ohAzYQmPF6BHy1irRxJpBhaO
	 ZOy6/ATaksT+1ul61OLcFQW3rsmUjfCY5kVtdWRsqBokIyGQjgR6vH13VD9+U3m8G8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=WsFdoj955IZxsDsV/aAG/wwCkg50KqFq3lXFdkk4lps=;
	b=yrWMRSgJpMmmaAa8Qiuc7wZXD6og3EmCNHWr+r8E2WPOKFHaW24t/R4GOc9PdDeAvKuJ
	 Rh1N3uy6mrqgGAm6b2RNfwRxOEjpiG5sgQsdzF/hoU4HN/Q5+SgoBIYlFlEIvxldmopOK
	 x9zVs8zdQCGvZ8Cwfd2Vtgfoo+3KEoBgXJKH0kgWBroEoFJ9ivreQXTa7Sa6pCP8B7f7s
	 77tRZdgu0kGcyhdo5f5ovcUa76UxhnU1B8sy1nMTcD6pdwZSy9A6Cq+7J/lH1+QJ42aPI
	 KfimjF01BK7m2j2D7ssPytUm7Z6CYw2QPawq8htzFbbsiuoUCyezH/x1dkdEXcFNwaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCNKsD7K;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F3D606A322
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 22:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F3D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCNKsD7K
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f01b0434c0so10804e0c.3
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 14:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458897; x=1798063697; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WsFdoj955IZxsDsV/aAG/wwCkg50KqFq3lXFdkk4lps=;
        b=rCNKsD7KkOPdNGHeoFoNF7Ruv+KkcfiJoVDINGw2odplNW6wwsFCd+eb253rsxS+Bk
         XyzQ5dY+AhpAS+NKrgC2VlJ2phveTDiO4L7R4/JZj8YOEN8KGumTg7yLSEW1FCsvuxOG
         kb8a1petCytJR21AzALMQ5eh21gSeJt053NKyyBKequIioc+vzLJRAM0AbH5WRvyKdpw
         XEXIxFqxNVLNi+FTQ4oeEY9V4h9Ju1BD+nDhFYStHhRmUy06sN3ZglUGA7BPp+COXhdV
         sg8v2aMKbjCcgW7odQxqaUCItqaMsJxzLxrsAw9h0/dQyPMvZHa9qGO2gz5GNsMcFJ2Y
         4t4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458897; x=1798063697;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WsFdoj955IZxsDsV/aAG/wwCkg50KqFq3lXFdkk4lps=;
        b=xw2RFfixGyceZgNvduGBJFWXM08lApv/UGSTzuK1N2flv1ViNCJtzy8XY7KIrYESsg
         /17hlda5fEvypYPQHM5nq3kYG2AotH7bM79buK4IJcH4jP3KDBYnmeQZSZD+wjyd3YJD
         KkPYpUThVKPmymLiHNbGO1bCK7jTC+yJJ3JPP5butZjHjMp1fgRItad4k3UNGWQz2aX6
         p0eopZ3CJYycXiTU4YNojDaFXVcmBTGaaCdqneX5gCZILvX29GEr6FQImvB6pRsM385r
         cTzm/e/OuTwqIzAErXRuY6pbIT3DmFOiOj5mS/zHoNKH4O0alJG4iT1WVBEQgRI/QxOG
         kLRQ==
X-Forwarded-Encrypted: i=1; AL+hErHwD9qb42TnJioc2zXbxAZfLqjNyHrbIVPkI7nZVZTBpbOoik6AIwyMfOh/x11jyuu2Yi4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHK9j2Y4ccxyMGd/ZHZJ+zRidXPGzbkMGwx433vcIGYC8JEQmYm
	tE1+36tuY/ndvXUvsR6SKpuxFDQzU7qpHUyFbx0THitokn3FjFtj3tdv
X-Gm-Gg: AZFdTZeAUIFHQntzvUKkY3gg45UxDQL8ElMJLI29tSK/oEupCdBNDHvfQ+v1cUck1Et
	yNq86VvNzOEUyEAHLJd62h7rEXKyGOVSHFhD78AgFP2FpjAFtocHpy3ACrpbqQoZtN5c4oOlK8z
	f4hAjnc9Lupblpkl7bEXcculylylY5zrqA8rcOUZNoHB+xAbNqga8KLNj8ARBdM/xfbI7xm1/2M
	7gQXRhmi9t20aFlLl6rwUwbJhmnleOJXBy0YLTpyFtTdtV4aTRr7DauhTXUWCsxvsswcZ1wGO2N
	unF6yBvOw16y0DrX5VHr9v42chlls7s3wVNkKUTjdUSP4D0F9IR+PLp5PXw5Q2mxm0RanCWw7t6
	7TxGWVnMrX4+vjxmTX9a6ZWUWY7MY4jsehJtRXNzrRk+XYIkFcgO22Lh79fwC8whqDQZHjGu/Ux
	9bJ9xLp8b8V+wEzjQYK2G8eqJfecLzXos6UyDgNkHfqMIL6j14DgWD6MnFGpdgZWy6q0uWZn3Xp
	teuo0zex44q7aUNOVzK945/+XU5hPYxLym4uNVWeNjUQ3rYYk644UMHDiEJvHKFjygpv+D8B1+u
	AtYyHrOO8SSihkCwV6oD2WxohG2+5vpZPIz9CihOXW2PFAWfXS7Y9qWvMCG/4tOfJ5h/g+GsRx+
	bIIZ4JInp7ot6EQeo+i4UQBRekLDbh6CgVwzLZnW6bIjnuAb1Xx3QC548udmz3p5j6n32+4xkq6
	9Y
X-Received: by 2002:a05:6122:1c84:b0:5f0:4b92:93ff with SMTP id 71dfb90a1353d-5f1ab6d506bmr2248340e0c.20.1797458896949;
        Wed, 16 Dec 2026 14:08:16 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b013fbsm1766006e0c.8.2026.12.16.14.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:08:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 14:08:13 -0800
Message-Id: <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
To: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>, <bpf@vger.kernel.org>,
 <daniel@iogearbox.net>, <andrii@kernel.org>, <oleg@redhat.com>,
 <peterz@infradead.org>, <ljs@kernel.org>, <jannh@google.com>
Cc: <eddyz87@gmail.com>, <memxor@gmail.com>, <mhiramat@kernel.org>,
 <jolsa@kernel.org>, <akpm@linux-foundation.org>, <liam@infradead.org>,
 <surenb@google.com>, <david@kernel.org>, <vbabka@kernel.org>,
 <hughd@google.com>, <kees@kernel.org>, <mingo@redhat.com>,
 <tglx@kernel.org>, <x86@kernel.org>, <gourry@gourry.net>,
 <martin.kelly@crowdstrike.com>, <andrey.grodzovsky@crowdstrike.com>,
 <linux-open-source@crowdstrike.com>, <linux-trace-kernel@vger.kernel.org>,
 <linux-mm@kvack.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261216034126.786115-1-jp.kobryn@linux.dev>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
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

On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
> I can rebase onto another tree if preferred.

Once you respin the patches 1-3 should probably go via tip tree.
Later selftest/bpf can be applied via bpf-next.
