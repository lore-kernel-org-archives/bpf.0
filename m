Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508928;
	b=gIkBqnXkFLcY1ieapkbeHPZLZjftv/4vayVN3hMeGYVeoXdKYmh+UqiTgdjD6IXEGQyu
	 wn5NV9PUxkmD5Tn4puceWYzkO2BhhjtNzL179yjnmEss2D/cjCB435WJ03WuzxS/Ugfvl
	 8WhyWsU7ILxE0y4Ga9/+Z4OevnDMIPO4qJg6tK/ZNBCbdJjyt3xVcH+Ieb8lHP7zR4E/l
	 wCBoMLNGDORcCSX+VGnS1Ur27VdRBwFgRvBjKjKylWLpA9mtAsv0aQ0pw703+QUzKtglR
	 SbNcTucKjV4U24HqgOpMkbHzJ2mxhC6qGKKLRmeoxMk5i8fAjmf3n5m4Xmb4lHVyEjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508928;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ppKH1p486V6f9K7NWfWBDcCQKDgTI6xTZStex7HjUdk=;
	b=4MvUhnU3yJpvtuN1TTD19xfT1F7GmNIxuuMLziynmi2Jx7oHglqC0HQRNuBXTmpIu+mf
	 pxAY0y0QwE3LJsaoUeF5ExgFMuw9hNjQKKmGJ4XrZWYy27PfiLrELv3PCIa6Hfuv8OzQE
	 mOTteo/JPuD390YxipTmt7PWDpj03hfudWVZ5nhEK0IJJasSC+jNaxKvAypLwOAolb+Vi
	 Mmii3OrsGwblKxgDTMJCnkKaXSwseNxUPGnJLuNc1Vx/7ZBCSk+gdxDHRRZGKchT4BKiX
	 mVQQOKWdUiKNVgRSAF+kukRuDxSFCbquXS6n2MwRnkmFwZwDlQ1bDXliOD54+5M2rJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="v7Kyz/V5";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PhP4P+pV;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52055606A337;
	Thu, 17 Dec 2026 12:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52055606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=v7Kyz/V5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PhP4P+pV
Date: Thu, 17 Dec 2026 13:02:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797508925;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ppKH1p486V6f9K7NWfWBDcCQKDgTI6xTZStex7HjUdk=;
	b=v7Kyz/V5pRbeNwk2fsV2amyFoj3X9NM+hTyG2xyELqRL2lHoXokPM0WU9SY5nEJ6fS6WTS
	NOGa9Ltmeuqh2zt+xkepyy3w6NTT1CyqseWAcm7UPK9J0L7VxdVYB1TRC3XCpQZ9Rcy3qg
	6Nm335VqEH7Qyi+/Ty1qla6RfXYjyx3tMUJJIXA0+qz8bq00quBP/+1Hlmhvn8L22pump4
	yrgUFr1uMELnI3r8x4NNgXvmCoG7+A+17dOxlAjDPZAPXrLFDI71erGN2uBLCkIg8RqbKa
	rKPipWDWdDUDKQIDIfC3EPIADO/5I0bSB+CC2pCSwoWIS0SiDZzt7Sj9cO/6OA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797508925;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ppKH1p486V6f9K7NWfWBDcCQKDgTI6xTZStex7HjUdk=;
	b=PhP4P+pVmj0mtozTjzlyk5ufqAYXS12LoAHXO4K3qebX7LazohsAnEIgcw1k88R+a/fs2L
	WW5ecn0UT487cVCg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>,
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org, linux-mm@kvack.org,
	linux-rt-devel@lists.linux.dev,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Message-ID: <20261217120203.TVg4xz6O@linutronix.de>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
 <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner>
 <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>

On 2026-12-16 17:07:32 [+0100], Christian Brauner wrote:
> Fwiw, I've PoCed another approach that allows us to catch this at
> compile time using clang 23's context analysis. It's quite obviously
> limited to one compiler right now and a rather new one at that but it
> does catch it during compilation which I find quite appealing. I guess
> we could also do this via the script though.

I was about to suggest this while started to read the thread but you did
already. I take this as we don't proceed the lockep approach any
further.
While context analysis is clang only it is a bit better than what sparse
did and generally the preferred way.
That lockdep suggestion would be probably limited to architectures
supporting PREEMPT_RT (due to PROVE_RAW_LOCK_NESTING) while this
(context analysis) does not have this limitation.

Sebastian
