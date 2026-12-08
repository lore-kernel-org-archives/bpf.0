Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691133;
	b=0Wq2kquJ82gXKfdfO9TiY/wdmi6qaNmb9WeJxi+2A+KFuGEb4Jlh+qmkI+WAJILBRTrf
	 +ETpmlmHktOKwtpVqob1SERxReb/UbA/5tDw1U3AWibh0CwaHHY2+jGl2TUM80zwPEiif
	 UFDButjCUGEz89vO4C1MQ7GBhCQU+qlUHpIKltqWWj1I54QqIQn9+mDKP9AQ+hAQ6oRfl
	 YxdQrFeXSe0ZngbCZmkEWSmuf+p0rlxBGv4aUj22dD83JJGTeEslmRrciZB1UuJB82zAK
	 5Z1Rw5QoneiSuC0kaJcOl6mKMAT6HOkNLDh63WtmO1ckDx6YS46lFD6faTaFF0xfLsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691133;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SUpCSjlzOpNTk7GK0CzCUlhIR8E+XwQ4swDjYvQHY+o=;
	b=QU4e9liLdUO7n7b7rjrLsUpsB8yEr3hya67QRvjsAt4OO5eZh9y2Up4Xl4/HrPnu3vOv
	 qfxyB7O+X8bSfyvsehtvoTM3QBg0y01NeAlrPPnShpO7aIRUZGu+XwcjnTJTfG53gztbw
	 RLVzaPjc9koAMcMJIf8JkUb95xL5s6Evt3Y346y3neWkhIEXefO4dVgtLmspOqS1LmvHt
	 H0jCzvUR9jklrzlWBFIv3UKLw0jglvcjaMZef1xKGIlABf4kGvUXQhBJzSeBdzbFfGPTw
	 8J5IN57mZGbNE+L1rnXWTTyK80vUoE2CYEPE1cQdk/L+IfSO6EiTj/hgPogCUVCq+PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMmO8Zus;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E69606A335
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 00:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMmO8Zus
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB9771F00A14
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 00:52:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691132;
	bh=SUpCSjlzOpNTk7GK0CzCUlhIR8E+XwQ4swDjYvQHY+o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=EMmO8ZusF4VNn3sivKO9qjV7PsnKu2Q5HB6dieXyjUpIVxdqjQFGD1ozce1fCZHAC
	 trjViC37wlAtXcfe4B1Cmzs7S3yVqxp5NUb49IqnydSSKPqK8T1929eGEtw34K0rKW
	 8zb60o4xBWU6lb3/8kSYkw8kMBDnYzAZ6hX4Fwtkqx+iR+Odj5lZxvs/tfjOkkhkAT
	 oT3sm189PDvx8cwL3IGvFzYUezNcX0U0aTa2WDhvFCZI6QDdRAkwRXcKIcO2fx06ls
	 QEo60vd+puqop11Say0kZtd9FWl5/CbAihcqp3rSXmH5J0coRSThkgoO49+4ZL2jCs
	 vqOr3t8GHCXtw==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f2049ea7aso279101385a.2
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 16:52:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFJS+3WZ/CtvqbsV2kMy2/Ykz7GV83a2Kano7b+w9B88RffCI2jkCFFCC02XPDB+R0uguQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+5WCjS5BOjJaVsrd6+jT6wxHcPMwLSLU5fQ5wB36LAhessZsU
	u4Xg5ONlu3QFPG8OL8eLYdqD3UdYOKG5BU6LwNSXiyzQz9k4pWvL9QBh1XpCBUCnST/EgIb33ko
	pTC1GY81RBLw8hNCnunhe68M/RhAS+C4=
X-Received: by 2002:a05:622a:40e:b0:536:9140:e2be with SMTP id
 d75a77b69052e-55e38d9e291mr169385351cf.74.1796691131973; Mon, 07 Dec 2026
 16:52:11 -0800 (PST)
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
 <CAD0eUrZWxcW+EipyPdPq_8X_tw2vhd1kf3tAa6OY8Rmgg29OQg@mail.gmail.com>
In-Reply-To: <CAD0eUrZWxcW+EipyPdPq_8X_tw2vhd1kf3tAa6OY8Rmgg29OQg@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 8 Dec 2026 08:52:00 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yP88=cy-CxZbpcgfJBKO06krgJ+tCSZiU03WZ64fPjSg@mail.gmail.com>
X-Gm-Features: Aa3M54qgZiCw8-Thyw3QCz6klgv6h7QXj9YAGlknRtzhWOcqu2bCo6TSCkRkccA
Message-ID: <CAGsJ_4yP88=cy-CxZbpcgfJBKO06krgJ+tCSZiU03WZ64fPjSg@mail.gmail.com>
Subject: Re: [RFC PATCH 1/2] mm/mmap_lock: add try_lock_next_vma()
To: chuanhua han <hanchuanhua802@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, Suren Baghdasaryan <surenb@google.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Chuanhua Han <hanchuanhua@xiaomi.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, linux-mm@kvack.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:40=E2=80=AFAM chuanhua han <hanchuanhua802@gmail.=
com> wrote:
>
> On Sat, Dec 5, 2026 at 11:56=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
> > [Severity: High]
> > Can vma_start_read() still run synchronous mmdrop() while the caller's
> > RCU read lock is held?
>
> Only without commit 44926897b6c2 ("mm/vma: drop mm asynchronously in
> vma_start_read()"), which this series depends on, as the cover letter
> says. That commit is in mm-hotfixes-unstable, but not yet in the tree
> tested here.

The patch is now in Linus' tree as of Linux 7.5-rc6:

https://lwn.net/Articles/1111668/
