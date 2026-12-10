Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891984;
	b=ZuWU3Ca/fnXkPTVjRUcAYjT2rUq4vgyhHUzgnPAjyxQAEwj4w/sgL+lGLLC2fK5veUfz
	 px4W9ien9rvXKokgUTFD29a4UTPvv+KJ2p6NJpzDCXhHwypDQ8cP4PO53H4wvBpcmSpUv
	 GFYgzOUbPq+YPt8NIEXmS0MoMDILgL5G7ZAtYTEqfU1Y79RIkajsgT/8eYSUXdJEaIBBO
	 2/W1BGHyWXH/j/wKmnb2JexTKBLEmctBrPBYL0lx1RXp9mwr0sGmwvJKupjyqSzJX+4Wq
	 7Gx6Y+br+eeUnfQvUQbceSZ/57myEFLNnvvl/mIWR5VnH5YW5IVUX3luNieJmAmnXXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891984;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=sxlypVZjHnDAwyQoUZdDJn1NTK9mcYdVroP8HBHie3w=;
	b=2+8jVVs0FS6rKt4MpVyxop7f0R+2CNBobww5A6ttTougQ7JblXPYqxP1kaJaS37EF20j
	 Lx9UMrPNVAAOR6ufv/vs4ZRxPhnrrA1c4kmbDlRwC/zup2BYoEynVCKJ/40G1ufv+bbOY
	 IhIimz5h3CgkIpSCa95DUk0piE/mBgyzyXYUYe9KiEMHoy8GX8Um/YmYPdrY9GW68VrRa
	 ViYZgGss/eIWLDwEscAkHPJUBxpb0b7QkiuvuPhvetFbo7Ae42C3N7HfrmsSQUo03qC3s
	 c3vfnmXdVKfqBEwtD8fxkOtmZxCboxtTGCXv3HxPOeaE4oDu7uwjOVjSc5WdgXHiEyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=DQ3qrU+N;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4BD606A31D;
	Thu, 10 Dec 2026 08:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B4BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=DQ3qrU+N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=sxlypVZjHnDAwyQoUZdDJn1NTK9mcYdVroP8HBHie3w=; b=DQ3qrU+NywgQ0VqqZ89u1pJMlb
	lt1W41smrEAANzB7qibyDdBOnWyZsSpMeNFmIw6hIbWQFUuaM8tsNQHFdK/l1ymKRasWXUG5sSLqH
	zKqDEc2rFyGxUlKxv1si1IhfdalB77w2/Ga/brdVOyMsKKFru07DYqIj6uWCZxMnbSNGnPJKy6A9k
	L9/Q26PPkuWg/jkye1ylQnVRO/qlPtm/joT6y7SI+7vLeKNPgrjbuJfxXPPsD3zksLHd+CqxaiC08
	1yu3dsT7b8DSvriQGnFXBCr9WVrEc4I+JL+TgsiltoVVkkrHYX7Mb4iqG4hx0mdq5OkvhmReW5XhT
	nNvg1kmg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZgk-00000001RJp-2MMD;
	Thu, 10 Dec 2026 08:39:42 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id A33163003F4; Thu, 10 Dec 2026 09:39:41 +0100 (CET)
Date: Thu, 10 Dec 2026 09:39:41 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Emil Tsalapatis <emil@etsalapatis.com>
Cc: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org,
	eddyz87@gmail.com, memxor@gmail.com, daniel@iogearbox.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next 1/2] rbtree_latch: Add lower-bound lookup
Message-ID: <20261210083941.GG2668564@noisy.programming.kicks-ass.net>
References: <20261209210653.7460-1-emil@etsalapatis.com>
 <20261209210653.7460-2-emil@etsalapatis.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209210653.7460-2-emil@etsalapatis.com>

On Wed, Dec 09, 2026 at 09:06:52PM +0000, Emil Tsalapatis wrote:
> Key-ordered enumeration needs to find the next node even when the
> search key falls in a gap.
> 
> Add latch_tree_find_ge() to find the smallest key at or above the
> requested key using the existing latch retry protocol.
> 
> Signed-off-by: Emil Tsalapatis <emil@etsalapatis.com>

Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>
