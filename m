Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773844;
	b=aKamG+TU0S3Cm1Oa4CLBMxm3Gf0qBWdKYJPS2Z83m4y9GBPjLRRG/qh49h+KiG2Gp0l8
	 D4cFUNK7BsyZQCuydSIzcRLl4WgSUiUvr+uTLrzeNNmwnwJNGdpNe+59ODaDlTw/bO3hs
	 b+1W8RhD31YPKKWO2EpFw4tAyh3YotPMP1JcYkyBqZXs2NNKRL+08adBBlrW8zWYyUlsf
	 KDfhnhXmQs79pEmoqYfPCaYXGPYGxkPugDcm5O8ScvkJ86ioMhMQ8TJfWBIWS22h0I01B
	 cz8o0BMKOTpOJjz/mMYsWr/xA3zp1MznhS4ri8ALva17T2ouYToDLXGuT8on2dgWBUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773844;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U644ya4RDiJ+FBAhBwLbVrwcmMYcSfcykps+H5SIbfk=;
	b=FiTUREspb3vgdMrURcrgh+rygpNhIF86P7GH7HHxqTNYy1RqA3IJNUqJUVTwjKHuvETE
	 1YP5cfgnzA8AMgs7h+YWuJ/mw5zBXoFjQrdSUwwZD1xGhmJiECShy1RESfriLk2OC1uIW
	 5Cbib1V9VdK9naMxVwNX4Q0F3DTE/dJcRa58ZUlscn8rZerw5rTAbVprGIRq12OwkU5XE
	 6w0VNNzSwxuXntc572gi+ZzXkYvVxOMErYMNkF4Xi1HExIs93592UfV+y6yXBqTk58B4/
	 CZ0ZgNpcKvW0lV78EFzajWxsP+9lBHnrYoNXqrr519aZbRy2NyGPfdG3AayDaK5mHaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1TljaBZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561F1606A31A;
	Sun, 20 Dec 2026 13:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e1TljaBZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6BB1F000D9;
	Sun, 20 Dec 2026 13:37:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773843;
	bh=U644ya4RDiJ+FBAhBwLbVrwcmMYcSfcykps+H5SIbfk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e1TljaBZABEc5N2z9ZRtyFJCvQu58BeF9DAruQr1mGmzab65+zKsLejaYJbiZyraP
	 MAd7l0Mnm1pNAkbyNBzRDMWHc11VM0jqZSNK889gK4UZZMJXxEJfP785o3eFsdKlvI
	 hAnHY/dCyzGfMfwyvYBOb1nbz/JV+hqjJSs1wgt5ArKn1A9gg8EqWgaRYsqXH4Rr8N
	 oRpWoJTYHOZDkDXLUfkQ0Yhs/brXWsQ2X8maCGuV/GW5Y7E7FOcNQ0U80F1CSv8sJv
	 hod9z5Xio98EO8sgLbEH51Aw7rwkpoe4dbhZlm99kbPbBpo2ANHw3OsCLMaN8vWuwH
	 REd33+tKwRVfQ==
Date: Sun, 20 Dec 2026 14:37:16 +0100
From: Christian Brauner <brauner@kernel.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
	Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Message-ID: <20261220-allzeit-gastgewerbe-trugbild-02806702af73@brauner>
References: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
 <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner>
 <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
 <20261217120203.TVg4xz6O@linutronix.de>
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
In-Reply-To: <20261217120203.TVg4xz6O@linutronix.de>

On Thu, Dec 17, 2026 at 01:02:03PM +0100, Sebastian Andrzej Siewior wrote:
> On 2026-12-16 17:07:32 [+0100], Christian Brauner wrote:
> > Fwiw, I've PoCed another approach that allows us to catch this at
> > compile time using clang 23's context analysis. It's quite obviously
> > limited to one compiler right now and a rather new one at that but it
> > does catch it during compilation which I find quite appealing. I guess
> > we could also do this via the script though.
> 
> I was about to suggest this while started to read the thread but you did
> already. I take this as we don't proceed the lockep approach any
> further.
> While context analysis is clang only it is a bit better than what sparse
> did and generally the preferred way.
> That lockdep suggestion would be probably limited to architectures
> supporting PREEMPT_RT (due to PROVE_RAW_LOCK_NESTING) while this
> (context analysis) does not have this limitation.

I'm fighting with myself on whether to push this forward or not because
context analysis is still limited.

The ideal is this:

I slap __might_fault onto copy_to_user() and then mark some function
high up the callchain as __cannot_take_fault foo_me_foo_you() (dumb
names for the sake of the argument). Then I want to be notified about
foo_me_foo_you() being held around copy_to_user() without having to
annotate all callers of copy_to_user() as well.

But we can't get this. So the only option is to annotate _every_
function that calls a __might_fault function which sucks ass.

If it's confined to a single file and doesn't have external callers then
it is feasible but if it's a helper available to multiple files it gets
ugly. So I'm not super enthusiastic about my current solution either...
