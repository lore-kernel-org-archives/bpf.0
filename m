Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896870;
	b=K6fySgIOxvpTEoiJXvdWxTYAJNKzYThF+0Ff5gnsxfUdZCuSr+aP+QDgbVUUa9a7UUT1
	 q99Fg+l7RzxL8I/Hsa1Uh2MmeMOymHbjoAvMXj3FJ5i6Zt/8hcg5435SZW+m0aKtystbx
	 epVObeABiGy4KNUp3umelTDTHtiYf62STsLBGduh+0DY9I6Kkb9CMtZolVCFg0aupCPYS
	 e51OKnAOgZQcsZQjoVB2mG4bMWPAo2LBPaK8dp4ljinRcER8VlLtyjmUayJxkEAqq7oyH
	 vrQiyQoK40tODZmCm0qoMMnEtetKWe77CM/myShtfaRNMu1MiUhC0kgkaq8zfeLWfcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7p7Jiah8BFp/jjEdlIVv3mycaVoc3xg2cxdpGjPvpIA=;
	b=O6IXit2nxCy+4F8r4wNqB2x4bEKy7ca6rJnuK4CBuxSuHXG+GujHoYDLCUxQA0NbenjV
	 bsXZay8xd2XCyljI+RS2fvIrTIuNbsL7FPCuOn/F68dn5EL5Isd/OYQlmE9NGVpDpuTl+
	 bjw4NQ3ntvaJWqUMFpJ9AKd7a4nUtGVNkGJmr6lafKk+nZiD7sg2AY40KlF1S0zvNsvrh
	 UOcc9bhkI/6+V1WTn2uIiP0qALj7lnaZzbpQmUZV4vRvViTBKd3JXSKCWQPUZWjJoqPjx
	 qM3e+HOr4v8nbVOIb9PkIwH6V2uMQVsL09cTfl07eVWcerZgt2qqA7jejAqKGS5PpQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YhSrSMSG;
	arc=none smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED800606A684
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED800606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YhSrSMSG
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-518a783d3ebso1800623fac.0
        for <bpf@vger.kernel.org>; Sat, 02 Jan 2027 05:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896869; x=1799501669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7p7Jiah8BFp/jjEdlIVv3mycaVoc3xg2cxdpGjPvpIA=;
        b=YhSrSMSGoHUjgU/ofuca1WPVs5vnXWCvOzvvLnR0GIz4ui/S4NLXqIRgPY5Wpf9j39
         m8u/C5RToTSkw9ODPEm9FV8GP+Hi2wGARrK0jmaht4dqzLOD0w5Bssxj9G0x4LnUARUB
         dv/avPCpF6etKp4U/Mg4zSfZRuaE+yDLZ5Zpjs1qjJILZGfsVUGtwj5wBCH9HCa+zug/
         iiHa79xv9tNmSNfjQuxmSvFbb4FcvyCSToA0prnA08LqAYTktkRkaNF0zTGcbgG6Lfoi
         j7c/lUtKVZ5JV593sYR13DnUyn4X0xzlnh4OAd28urMfJ0Le6yHFqS7BgatMXELBNd5b
         sOEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896869; x=1799501669;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7p7Jiah8BFp/jjEdlIVv3mycaVoc3xg2cxdpGjPvpIA=;
        b=artY8lDupcWlFp+JXZ6OYiAll1gtHaAAMiHR/vDu7x9TLLkYLf/XxGqq/MNPMD8eh3
         NbltIxqDsfcFbxATTFB/j67OGDK3Bu0L28cH+8SHD5demQH3zPOTrhfvIHgA+IZDF4+3
         MTkZkiaShQ0UWx0B8tVBBwxcM7IN2YPwNFVuW1ECWPSShiGy27MtWYfQKK4+G1oPLQsi
         zz374o2vVlFiQmpab5Zh/1T3aUNs+yomg2Y6zIBPkJpmwhRBg9Dh6T182DJuaZmkvgqG
         pNYmw0HOh6AyuGHqu6M8pvangzh73rllSvM4nu1ukizmAV2D95fCHq6s9nwtM06OCsQT
         ik7g==
X-Gm-Message-State: AB4q+uFIGtOdXrNWtApk5J5MCJowhSZo7xE9NpN9ubq3uqCYq0a+Sd/y
	Jvi+3dJNaxHX4JjB1tCqCDYVRD6qN1X/p8Aph9ptAmewr84E/YQEZ/NL9Q7aT4GUL4k=
X-Gm-Gg: AZFdTZfr3xogb0YV4nBYGmySyixymRkigUDyhfWvvXAS8ab5CUwU1IFIsa537S33/5C
	PPcRnzJUJ0crQP5VPduMoc3ed1UWfiYrIdy3pXQa7nrFlRnNJZxM3Qmpz/Vzt1RgmrB5AxkIA1K
	IQsxdVsijzyMYxrcY789a2BdREjMUZHsddqam8/Mat7rMj72MIFxTgqSf3EUoCHnPCi56WuUYIg
	tBLvyAfzkNVO+qVXouEuIEpr7PAtbe6iThzQDMy3f5jFL40C3YmOkoQZ6m07jDKNjEvsvVf2woC
	vmpjL67hFloXHPfmmHU+EA2Eq+nR1jPy/sMyFpCYyL1wN3Onifonve6d+N/SVZOC6d5ZimrjvfE
	RXXxueU+dCiJJKBSBiK2latSUOeKN4AgW+B72YFT/TFlFoNCZqY2VXd1NkQuMfmP4IM3yMZEQvJ
	Jo/RE7A66Az8fuO/JlVM/f98JK47m9no3jc8P1tLmN9Nq0xyhvN8ASNqDUaZ9DMhveIcEmOXZXW
	EsVt8FW4P0n01V1A60s0jnRYO6udxyJ1RLs/id8Ri+FgvqYsugxefIxqYiQ+uAi2zNxL7MrVj/+
	oiKmpQklDgGWWFZ8NIXYqGLC6Wwt8nHqxKnOzE+Q4M8Q+no4XHX+/Az4zbDn+eTsZAoWsCW++C/
	nCRTXYEnlD4yIS8MWdAi0JM+ft5jE5opSGOJCqXn3yV2gWUbOUzAMdaTkgg==
X-Received: by 2002:a05:6870:8131:b0:518:abff:ab1 with SMTP id 586e51a60fabf-51a7988fadcmr31041549fac.53.1798896868875;
        Sat, 02 Jan 2027 05:34:28 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:13::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31362629fac.11.2027.01.02.05.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:34:27 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v3 05/10] libbpf: Add a record API for consuming BPF ring buffers
Date: Sat,  2 Jan 2027 14:34:26 +0100
Message-ID: <20270102133426.801732-24-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-293048@kernel.org>
References: <cover.1798645332.git.memxor@gmail.com> <dbc73165f6718aa0afcdb324313d218e9db3d020.1798645332.git.memxor@gmail.com> <sashiko-outbox-293048@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed Dec 30, 2026 at 5:13 PM CET, sashiko-bot wrote:
> [...]
> Should this documentation note that callers must also call ring__release()
> even when ring__next() returns NULL?

Yes, good catch. v4 adds a sentence saying that ring__release() also
consumes the discarded records that ring__next() skipped, so it has to
be called even if no record was returned.

> [...]
> Could rec and rec_reserved be placed at the end of struct ring instead of
> the start?

It could, but I don't think it would change anything. struct ring is
allocated with calloc(), so it isn't aligned to a cacheline, and the
callback path's fields were never guaranteed to share one. These
fields are also only touched by the consumer, so there is no false
sharing to worry about.

> [...]
> Can r->prod_pos be updated as soon as r->producer_pos is reloaded, rather
> than after the BPF_RINGBUF_BUSY_BIT check?

It can. It only saves a load while the record at the head is still
busy, though, and in that case the caller is about to wait for it
anyway. The reload in ring__release() is mostly the same story: the
caller usually reads until ring__next() returns NULL, and by then the
cached position has been reached, so it has to be loaded again anyway.

I'll leave both as they are for now.

> [...]
> Should this skip the store to r->consumer_pos and the smp_mb() when pos
> already equals *r->consumer_pos?

I did think about this one. The store only repeats the old value when
ring__next() returned nothing since the last release, which in the
documented loop means a wakeup that found nothing to read. That should
be rare, so I kept ring__release() unconditional instead of adding a
compare to every call.

Anyway, letting this be as is.

> [...]
> As reported by Tamir Duberstein on v2 [1], does smp_mb() from
> tools/include/asm/barrier.h work safely here on all architectures?

Same answer as on v2: I'm keeping smp_mb() for now and leaving the
choice between it and the compiler builtins to Andrii. It's a trivial
change either way.

On LoongArch the tools header also turns smp_load_acquire() and
smp_store_release() into compiler barriers, and the existing ring
buffer code already relies on those, so I think the header is the
right place to fix that.

The Valgrind part is true, memcheck does report the x86-64 smp_mb()
for touching the word below the red zone.  That comes from the header
as well, and it's the same for anything else that uses it.

> [...]
