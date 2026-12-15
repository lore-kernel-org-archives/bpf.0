Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342117;
	b=Owba+pujuB0Ni8URiamKvvVJIVXC50F+k8eCnoKHOu/GcU0iRJxLfp1EaEICamu8Zho8
	 XTzTqFvGnHjK6RszmNTHXiJFvKYlcH0Bq0+vpJaTnnER3wVsP35FUxAU81s4MlI5PlrN2
	 pERiXK8kzu25qYcEcFVVCbxXxucDiYkrMP3u8u6gIFz/6MWgkM3674FB5zbhRMzug4aBr
	 ghfREngF/M52VviG5ITQp+bcmbm6N7I3NC5GLMcFxEljdnpkHlwxvPpSkTSHTFGn3mzMe
	 hypVEDF36X9p/I5Dyl1+eGVcXrJmFS8SQ8IUzfGXib+CwPw8VsyB813RcwP0Q4lX9pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342117;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OAzzWF/1usjQ84J42uMbnmEmycp1cZ87SRQrs4jt2xE=;
	b=oakIFXt3Wv+N4Z4/cnVfV0WcOUjBiKQvK2Y0PeADMzyHOXyaO/Ue4z6b26RetoYkb2xa
	 DEY+09AwdZO9mIYU6RdxOq9Q79EJUMcMYNNYvlApQ6bczSOgOCfgMaN/02VDdvmjzyTRt
	 5EoK+pCG1IEswcCuwTWjZY2mKzDPSUyddaufj1E/6ix+lxGHnzhGb/sXRUIuOmsT4gavt
	 ytnSwn8wtmMEl8IZtR5MyVHMUgVjWoHOIF14uHQd00J2ulEJowSW6ZRSCA2IdJ1/RyqO5
	 pUfpbSmqFwI/EhgDdEpy+x4q9S/O7yjPLDtQePJQyHV72QLzLzYiFURjUSFb8CDRfMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItXnWMho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6D8606A31D;
	Tue, 15 Dec 2026 13:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItXnWMho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BBB91F01564;
	Tue, 15 Dec 2026 13:41:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342117;
	bh=OAzzWF/1usjQ84J42uMbnmEmycp1cZ87SRQrs4jt2xE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ItXnWMhoTEFcmXQKml4jsE5TDZUPmtrLSaCBhTczFVeaxNpaeKUF33REyA2w7PW94
	 Rwi0yLMH/8RNBM6vYh7N90n3G5J4JE/aDroLC26aGB2p+M+POQaajL1cnPvIc+cpWz
	 WFT4dx+le2o98pHe992VSQWQVD951MEF+oDamybr7ajiNob3FK0JdqDeFh0AalfJ7+
	 eCZM1cZpPBFhZxkRS8Ul/VCtwCJHEHcwHovRcGRiLbiFSWCKCHCEtzARJmtO5gfuLR
	 3dadDMht2CITM6YSnPRTnGZzv6UrDrjaFTbapPolNK747ww3I8PSL2n4vmth+qPTRZ
	 OETK/mq2eVaoA==
Date: Tue, 15 Dec 2026 13:41:49 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH RFC 08/10] mm: give mmap_lock the page fault wait type
Message-ID: <ayE53ie-R8kvX1Sq@gremlin>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-8-0c9180dc78a5@kernel.org>
 <ayE141yVBHzTEt52@gremlin>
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
In-Reply-To: <ayE141yVBHzTEt52@gremlin>

On Tue, Dec 15, 2026 at 12:54:50PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Dec 14, 2026 at 07:38:21PM +0100, Christian Brauner wrote:
> > might_fault() takes mmap_lock for lockdep and so does everything else
> > that may fault in user memory, e.g., gup. And whoever waits for
>
> I think 'takes mmap_lock for lockdep' isn't really quite accurate, and you
> _really_ have to mention VMA locks here, as it's what most modern systems are
> using for userland page faults now.
>
> might_fault() -> __might_fault() does:
>
> 	if (current->mm)
> 		might_lock_read(&current->mm->mmap_lock);
>
> Which all the userland faulting should call ahead of taking _either_ the VMA
> lock or mmap lock.

Oops, no, wrong :) my fault for not checking, only for the kernel.

>
> And slow GUP fallback for GUP-fast in gup_fast_fallback() does:
>
> 	if (!(gup_flags & FOLL_FAST_ONLY))
> 		might_lock_read(&current->mm->mmap_lock);
>
> So really just needs clarifying that the mmap_lock covers both cases :)
>
> Actually VMA locks do some lockdep stuff themselves, but the read locks are
> all trylocks (and the canonical way of ENSURING a VMA read lock is to take
> an mmap read lock first then drop it after acquiring the VMA lock, and VMA
> write locks require mmap write lock, so I think the VMA lock-specific
> lockdep stuff can be left alone here.

OK so the series is about kernel locks, but I think VMA locks remain
pertinent in that it's both about 'will the lock holder fault' and 'will I
have to wait for somebody else's fault' and the latter is where they come
into play.

You'll wait if you're a reader waiting for a writer, or a writer waiting
for a reader.

And in this case we're considering only kernel-side so it's:

	| Our lock   | Their lock | Have to wait? |
	|============|============|===============|
	| mmap read  | mmap read  | No, mostly*   |
	| mmap read  | VMA read   | No            |
	| mmap read  | mmap write | Yes           |
	| mmap read  | VMA write  | Yes           |
	| mmap write | VMA read   | No, but yes** |
	| mmap write | mmap write | Yes           |
	| mmap write | mmap read  | Yes           |
	| mmap write | VMA write  | Yes           |
	|============|============|===============|

* If there's a queued writer the reader will typically have to wait for
  that.

** But the kernel will then have to acquire a VMA write lock to operate on
   the VMA which _will_ need to wait.

So I think TL;DR this approach is valid for both from a kernel perspective,
actually.

--
Cheers, Lorenzo
