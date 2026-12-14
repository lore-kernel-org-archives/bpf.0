Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288310;
	b=YSmTs7wDuhqU0Y404lpRBf2E/cxntrQ7OXdJLQQc6kJTorSZpfffkuL35ZtTKvZmdloY
	 fMiXwf+x0l/Pn0xuCDCUp6lGsvbSN3tIcXoCC1+NxJjMe22c4RAeSzT9zFbyE1BmcBAry
	 IymQmXcqLxqfxcbWG+bNJP1u7s8vb252/ulw2vgQc28vsyjBftKlfe4x1JrvYw46O4m+q
	 u+bYBCl69qkuxlFXODOpEdDlfhOZdGgTXEP3z30uQZ1TNejXa01Ndx2CNxqDW0M2utGWc
	 fU4eyyfVJggwRyKJxwohPZItHlzzH+pv8clpEL9+7rR7SJ0vpKzrFv4T8+i/dH293aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288310;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f5Ht1XW8bTYirImQgwVmYdb5RzlNebDlHMHBamYcK1o=;
	b=SUDY3XMAklCVaisxqLIqrqfXehYIY7tiNGTlHcul2KedEL3OfvDr8hRMBW5udcccfUnb
	 93qway6EN9L7LJVZM7wqRMROktM7GEQa2DQgmcsbKHOr7U2l31j+R8dDCuWPZZGfj1zD8
	 PL7hbpvhNj/iptG2GBd42h7kxoVtc32EuhtPtgNmPZ3JAhAVG/hNelSVeri1Unh6h5Imy
	 SxLNnqioHi0PUsTR6aNajAE4fETvIyGetWuZMmFEiiMv/NALNaKd3QAc4HRD36giLYO9w
	 qGigWd2a0Z42AOYR75juKuCXn6xo8QOyvNLrmFOezP7ZNuRpwtZ/12u8A8kdsHlj2sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gpk6UTmk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02194606A31D;
	Mon, 14 Dec 2026 22:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gpk6UTmk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96C521F00936;
	Mon, 14 Dec 2026 22:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288309;
	bh=f5Ht1XW8bTYirImQgwVmYdb5RzlNebDlHMHBamYcK1o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Gpk6UTmkdBzr6vLOeKulls9JLiTx6W9sMcKucTYEzLBFgz1rmJyjunbyPnIr9drbv
	 Bu4TZn/UgaHx5HjuyuTEPiG9XKiPCKVRpEzJwa8wjdlbEi0JaDY214Hjijnp5yP+zn
	 8oIuiLv8096ZvypUd5GsagidmddXYG3YmwOXIt5q8v1/Onz9CJH1EyhvGH5OX8BVc2
	 G+xETMG/95EgvNO+kB/4jQQuUXlWNrHd+o8GU4W+/LCoULQ/9ePxSPe+s1TYZ1cWJW
	 s1Gk/kGHbyOdpcHs3fdzjBoPqXEQsI9G/dSr6ScekJ0fnkLlSfFE8pilGbofjwYe9Q
	 4nQNfdcHpJSog==
Date: Mon, 14 Dec 2026 23:45:03 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Message-ID: <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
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
In-Reply-To: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>

On Mon, Dec 14, 2026 at 02:26:43PM -0800, Linus Torvalds wrote:
> On Mon, 14 Dec 2026 at 12:53, Christian Brauner <brauner@kernel.org> wrote:
> >
> > It would be great if we could get this. But I have zero idea how likely
> > it is that this gets done in a workable state in a reasonable amount of
> > time and I'm swamped enough as it is.
> 
> I've wanted a "specialized cscope for the kernel that knows to follow
> indirect branches" anyway.
> 
> Something that is more of a text grepping tool than a compiler, so
> that it generates call chain graphs that are independent of
> architecture and config options.
> 
> I asked claude to prototype something, with your "user copies under
> namespace_sem" as a first hacky trial.
> 
> I'm expressly limiting it to our normal "operation structures" kind of
> model for indirect branches: not trying to do anything truly generic,
> but something that recognizes our common "VFS function pointer" kind
> of patterns.
> 
> No guarantees. But I feel this is the perfect kind of thing for our
> automated overlords to help with before they kill us all.

Great, if you're doing this I'm all here for it.
