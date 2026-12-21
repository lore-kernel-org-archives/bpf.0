Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840690;
	b=MLcUJA7Ka0Ai97uNSzucixbWV+LEF/8ND7vJ8OBuNnXeZkZuzZQPYoNypGXhKVtaYoFx
	 HNLPs6FB9jF1G8gMaEo4sLVakpoVKUa5c9zC38B3pO1783s7u62A5WEpbiEIFbvG7d8d0
	 a9OWmbRJZBGiGQOpT7Q72nWmXf4jbMSnZL4v6G359whqbdYpnkEpTjsvyZsNZnDVHfSKX
	 VbvRjVEfqUtf7lBYlTJLumtKZajLWti0vPyfAKPCYkmlUNusX+mhS8OhpCfcWWZWOcir7
	 pBNHx8asgn7i9xWuhzU3HC8T96mewR2BS2/DTIqj9xQGqgwliurixZai5JAsvJADp7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840690;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=l3uMrC6wZPrJjxPb2BLzUt2bvTHY607/n01MDiykeY8=;
	b=hDSuvU1muY57QqFlalx6SdAMfggJyNePGFBImpURrsS9I3rQSaur19B/v3KdQ8C2P+7p
	 a5ld50YXI364o4SmbkvrRZPYI9sk9jcnyQRgigdZmx/mGoLEALU4qylmGZI1pcSGEeP+6
	 qYphkqQI9PPs9/jzGQnmsQZkKZgup8olTnggsNt92Xe78W5cGA7YP3Q9/sdx75c8FIMOL
	 BpTLNu7fjoguucRX2+tBohlNNB0JHj9LLxP+uFR+DKIoRYXy1Fb6tcyVtA+dc9oTFsLYk
	 qg9jyhXFGJRiywRD3PIOIWLH41JCEJpnGyMqwuRxYLnMNoej0b54ucTWansK5Feu4Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIK4UCem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73493606A31A;
	Mon, 21 Dec 2026 08:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIK4UCem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F061F000D9;
	Mon, 21 Dec 2026 08:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840690;
	bh=l3uMrC6wZPrJjxPb2BLzUt2bvTHY607/n01MDiykeY8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CIK4UCemCMevu/F9eniGbzjvyYfYqxuOZXaWpuvrNhJ42xsUoXHpjihq0wdX7hvMo
	 sy88E2BFnovlY4AEkPaK7i3hfTURVfprTJi8cpiooGhTBRCtvQ8PKi3n1k/U6SpOBn
	 HyvCFk6X5vQR/yhDRJWYV3+g8+6mFjjNlLd4Q/DdgImA+hZ2elLeEn8ZD7q83Ionrp
	 j5OkW97PllvDAK2iXaNoVASC8OlbvdkQEPE/FYb4E589MC13ljVNPreZOumyvvm+YV
	 tIPbMgIkqwl3UR0bOzkmKeWn7eF1WkK3Kxi6H89c+ug6vJVoujItnwnzGKEQw1Zsu+
	 OBIpiVwkMFfdQ==
Date: Mon, 21 Dec 2026 09:11:14 +0100
From: Christian Brauner <brauner@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH RFC 08/10] mm: give mmap_lock the page fault wait type
Message-ID: <20261221-spielplatz-letztendlich-boxkampf-03e9bed143b3@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-8-0c9180dc78a5@kernel.org>
 <ayE141yVBHzTEt52@gremlin>
 <ayE53ie-R8kvX1Sq@gremlin>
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
In-Reply-To: <ayE53ie-R8kvX1Sq@gremlin>

On Tue, Dec 15, 2026 at 01:41:49PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Tue, Dec 15, 2026 at 12:54:50PM +0000, Lorenzo Stoakes (ARM) wrote:
> > On Mon, Dec 14, 2026 at 07:38:21PM +0100, Christian Brauner wrote:
> > > might_fault() takes mmap_lock for lockdep and so does everything else
> > > that may fault in user memory, e.g., gup. And whoever waits for
> >
> > I think 'takes mmap_lock for lockdep' isn't really quite accurate, and you
> > _really_ have to mention VMA locks here, as it's what most modern systems are
> > using for userland page faults now.
> >
> > might_fault() -> __might_fault() does:
> >
> > 	if (current->mm)
> > 		might_lock_read(&current->mm->mmap_lock);
> >
> > Which all the userland faulting should call ahead of taking _either_ the VMA
> > lock or mmap lock.
> 
> Oops, no, wrong :) my fault for not checking, only for the kernel.

I'm still wresting with the precise semantics of all of this.
