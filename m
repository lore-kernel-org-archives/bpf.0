Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796611234;
	b=SjaBY6EYzN5dePNnDWvastriQpmXhvArvEcjmFS0TqDj8cvS1yAtzs2agXDytD+AkBj/
	 e0B9c6UNXHSkMP0bhRVrsmytMBP4elXjGf3U2CCdg9NgclC2G9ijHcRb4iEDHLcquCPFF
	 v9DZSpnE/EV2YQKjxVjravRsGz17/kQFTaRCnT3AeCyxCo9nGprwiiX0HnKPpr5JYN0NH
	 8e612U0RlE6d45RySm1nezT7cMQYDcex3f/f9xjNL93848EWakaDDdF8etHrqbPl9e5zK
	 Awy2lCdQwi7hdvXk7afNzVHUDw/4AdaXkWwBMgTcstEBYaOuhzOJJyVzs/PdD7ERq5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w8O8VUc+x734JUQYewh4lXAz5LrWNaFQ7tAVXhc9foo=;
	b=CcxFE/wq1ViwwxcqScnzE+W9a2ebMBVNQEm1okPYx5wjmtHG7joAMTxl1znUuWmLJKFQ
	 JEDV1JRG0/TJMcZmL9LDLcPLunAZtS4LPnmVni2Q1UavYc8DmEV1mfmczduUNH+VWPdeD
	 QRdcyff2h1jfhy57xvJqOY6ZvYznYV007zs/YvCdxJtolQfaaEj8F5EBjLdbInZbydYWa
	 IutOJ7TuAgEbLUetKIcGizK+Xt+fms3Y7uAG3Mk6m8pu+CCshjbTHmR5arVN1ABv6UqTg
	 sOkTmTOcjnl7TDQBY03NyCIksg6duYVF2Y6jhSsaknJ0gE/JB+KyVxuKB8R60hfRtRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FchWqd28;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7747606A68A
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 02:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7747606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FchWqd28
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b0083b2fcfso2413891fa.0
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 18:40:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796611232; cv=none;
        d=google.com; s=arc-20260327;
        b=GNUJDbdWCBkzEuTqgiEH+CFmNKZ5oM6pdsmgj4HTr3dxkCR9xOgghJ6JizP9xyZEmU
         6EmGq8eAHWSOn3UMquRYJOg+nc/VVb7B5e8YW1N87WksK/jpVFtr4oHpdyvvWgSedcE3
         qwj+i1TTeP41FppZ8PPOnS/9z58grJ/edfFQU1PMEFAP0Pifntom+5pyu2VP2CD77QK+
         MZrhcA/kti+1Hw9pejCLpzoYyAScYIcllffVxJ3sur5wd7lL+5oml2Re+EQB+Ovzez00
         pohB9Qw5LG2dQBcOcibi8EqawUdPv0swvZXR/P/XsOZnsxHmCjGqjDUaOkoO/WgxUrzG
         3akg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w8O8VUc+x734JUQYewh4lXAz5LrWNaFQ7tAVXhc9foo=;
        fh=WUDTtONuiNq59vcnSWJA9Rla+B7nlohoaQAW4Ne3VoY=;
        b=XGs4r3iR+/c8ELzGjwz0q2F1OQ9LpXeC9WG3BHQCptisjk3jIIZxluKQxEmzC3y/Jt
         1wA37HavNB44as9UqpyVt2icIUP2/o9GJAM4Vga4S0byddHnPLWYT8Agx2J18EDZ1r/V
         H+rcMHevS7pRBRBY2OrMd5lHZUYxv79dtRLbOYC9d6l/dkhUOYcxsQkAjLUg0KIhfib2
         XvFQlZU79XL/u/198hAOWsHxz9Ect6rdYpeNP+e+w6qkICmMzX4vSeb5RD6bGVHhDxRl
         VanMZDNAaa/meW0t/8z8ulN4qrtxOaYlhBBm+hY3qlk1o2h5O8g36k+ipzuVOdyj4vGm
         pZmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796611232; x=1797216032; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w8O8VUc+x734JUQYewh4lXAz5LrWNaFQ7tAVXhc9foo=;
        b=FchWqd28/Ei/vUGSDme6RYSjc4yZW1+dIihZeHlsRAfB0CUbfwu+PfupXmLaYWlb32
         TN+3BCS+c9iajjexGWoiXQjuiGJ4BEK3HmLIYtqgXNa+Po6XTNTM8WpoxE72HPHU0TcS
         weSiEj4P94zTrXG3lornyZN5IQ2pqOsJYR4xKMw5YwpNELOWY7GqShLk+DNwjWU36ppK
         DqlBXdp3hCN3Z7MT9pSTujYF2ObO1UaNkqyugcbzBNqpjqJ22zpy4pTOEEUihzKlv78/
         B3GuEjqm3duvOYMFwQrGw3TtkcYqqGm1asYX71TkV1SVBGjAFUdGGAmOnL7tXnDNhkTp
         xbUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611232; x=1797216032;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8O8VUc+x734JUQYewh4lXAz5LrWNaFQ7tAVXhc9foo=;
        b=xmSc3Ky0rhDsX2lfXA5b+avGrqMHx6bdwWFLoSqtKGv3tgbEBT6p8YJ7OFqNkpx/Mc
         9ZOIInKFbDnJNjsb5zV+Bp/DHpsyj6AG5xth9u5NF1pZY+Tz8zvwMwlwEBMJ+NCmtxXi
         26QdSe/CVeuFM20UdQAIukRdA76xsZNvWY88RV+6WSAfeX+tM/UEn4MDrJYf4omMJr2x
         wC/kMhgkij1dsqnNMmcpcrOwCdzE22ghRiwl5DuYXTe5ubKEWH7SQ91npdga0mJgC8o0
         3KmWoRNsOuvo/4shygjRzw7IKlNCtNa60Jp1O7DOfNhUs+sK0PmM5jI89zSqhm9XXE3Z
         rlOQ==
X-Forwarded-Encrypted: i=1; AL+hErH0n7l6cPz4+4aLGTTy66pnVMv6Ox4Zo4Q2JLehyF6p/52OTP8nlvaEHGZKv9CB/uKVQnM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/VoFv4XNaaDbbfaTtPQVcy7u0pu/MI9lKSHp+Zf0Q22qlfko5
	F6ZXDamLvbAgdtSZ5uMvGV29LZ1j0xIuyu5xThqosEdf2Fogs/ACczbzJB5r/t3NG3mz+yZFi64
	SLCJqte7PlFYN8APrhrUN1Q/MrvZfPhU=
X-Gm-Gg: AZFdTZdI5+6/5DrbSEvQprsnDWg0J4R5iGwj1xVJepcyNC2Erg3eYzmyWRDxc9Z5wBR
	WkXUdgVvwojIrG9OPjw9NgbPAAl58gMITPsSwdJxkHSU1B2g7ywGJtjwQ5ss7x/eZbTBN7EgArW
	N+Xe3n7jnp/oFAZoENVBXNA6YI9IilG0L+7mf7OqEeWv9CCyTUssLmDFWXqhbQ2dyttXva2sFQn
	bGg7R8ZJ905iC9Gc55n9HCVMkma+0e7kQzcXblVxqGPHd3uzf9Ib0p5PWCazOPBSeV46sNU7pKt
	2CoyBiQGQ9gWjg62eOYIA6wG29CqDUojuCubz9bXQ10mucJRcBHDJPacyu8JeC96rLksNZqe52F
	JWwILezNNXcjVWTOyHvOGRhMRgAymkF7GVxqhzw==
X-Received: by 2002:a2e:9245:0:b0:3b0:19ed:2bfd with SMTP id
 38308e7fff4ca-3b019ed32a5mr8757821fa.1.1796611231823; Sun, 06 Dec 2026
 18:40:31 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
 <20261205033951.1811578-2-hanchuanhua802@gmail.com> <sashiko-outbox-251025@kernel.org>
In-Reply-To: <sashiko-outbox-251025@kernel.org>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Mon, 7 Dec 2026 10:40:19 +0800
X-Gm-Features: Aa3M54oiEhkW6bC-XrXn8NvfkrNR265p40r6F1bZMTcY4odsmUb5_PVQDBugzVM
Message-ID: <CAD0eUrZWxcW+EipyPdPq_8X_tw2vhd1kf3tAa6OY8Rmgg29OQg@mail.gmail.com>
Subject: Re: [RFC PATCH 1/2] mm/mmap_lock: add try_lock_next_vma()
To: sashiko-reviews@lists.linux.dev
Cc: Suren Baghdasaryan <surenb@google.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 11:56=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
> [Severity: High]
> Can vma_start_read() still run synchronous mmdrop() while the caller's
> RCU read lock is held?

Only without commit 44926897b6c2 ("mm/vma: drop mm asynchronously in
vma_start_read()"), which this series depends on, as the cover letter
says. That commit is in mm-hotfixes-unstable, but not yet in the tree
tested here.

--=20
Thanks,
Chuanhua
