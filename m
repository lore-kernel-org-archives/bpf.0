Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121675;
	b=bXAPfPpdrxFncPTT6tRfBQXuWC6qSpajzbxbNte2RBwe/illgbU+3CotQOGt8d6KWFl6
	 9vuCPlz5LPzTrqLp01P5pfgVlWthjZVOP4NiuG6d15V9mgz5DdeSvB7LGDKvc8SwvQTVa
	 PcbJAJiuGdOtbbPmpg+8/hk+A4veJnZYQ7GPp0lRMdeuyU7atDjaOWOE5TAMzxjyB+0vU
	 8nUNAP7PR8ZTa77V2mDfHXfpj2xzOlMwE5pG6SZpj3GP65OJGVZAZxXFNkOEM3VMsF32V
	 Z7zFY5oUzWo0HrmFtx5A3H8k4/Kl6oIHFRDvZDHYyRM3aRZ5qye29fWWiM8oFlF+j7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121675;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TMls2m4mDQnGj4UbhrZ8Mr2W79PlZFYdhqdPZmSw8gg=;
	b=btpYoloJdiTj7ryoONvzjeOn1yVPDTIZNq30cfxssfZCknvf18UmGIP6O+H6X6JyTJnW
	 JBZu8jjPpoxrhMfkKbZQ/fjFEAwrbjh2igYejV/nNGeZrF/3/4M+HLRR0LRdLoEScCT1/
	 CuCpfW1CumEpieI9StJRr0IB5VI+L9mv8UHUTHzpg6vBN2Xw0x9/PV5SOfabd8phMcI0Y
	 I22gB9JhWcFT+xvAIGmFygE1WtZz6bUpimjmrSalS957RQeGXU0hoiguYM5UjM2VdLcsL
	 JoM2Vd/BsrDwMhEjVKcpxsvNch3K7Lj76ftdVGa+pE/5EyZKEPltY2xHtGol/GHijqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ctz0jk0T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C168C606A320;
	Tue,  1 Dec 2026 10:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ctz0jk0T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C0971F00893;
	Tue,  1 Dec 2026 10:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121675;
	bh=TMls2m4mDQnGj4UbhrZ8Mr2W79PlZFYdhqdPZmSw8gg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ctz0jk0TRoxPXX3wW2I60S1/PmXNKte7fTEzfxKEuZ3BTJtrV2++Dw29suwc4Hile
	 iPnCHC8I7iz6PrqSshhh/calQWYHoEHpeZb7npMdxXVY6Hmb2DyocRlajoRnBcLy1W
	 HoApnDcR07rmLLbOYeFZrOIcgCfDwd/MPDaEe3tDgADljrXd3mXSxTJRKoplasszks
	 U7xARdOr0uD54busmwepNxUmQiW6RCKYOEMfufQK+UVdCFDKMr6X5N6m2fbRZuCG5b
	 50j86ZKorxEQzue69laA+mJkkBcHd8WAsV4cIwZY/BMNSFpYPOl1NlS49+G76Tx0u2
	 apE9JTB5eT5xA==
Date: Tue, 1 Dec 2026 10:41:04 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Eric Curtin <eric.curtin@docker.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Ard Biesheuvel <ardb@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Greg Marsden <greg.marsden@oracle.com>, 
	Ivan Ivanov <ivan.ivanov@suse.com>, Kalesh Singh <kaleshsingh@google.com>, 
	Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Matthias Brugger <mbrugger@suse.com>, Miroslav Benes <mbenes@suse.cz>, Will Deacon <will@kernel.org>, 
	Vlastimil Babka <vbabka@suse.cz>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Guo Ren <guoren@kernel.org>, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [RFC PATCH v2 00/43] Boot-time page size selection for arm64
 (core)
Message-ID: <aw6dC1gQL9qK9LDK@gremlin>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>

(Please always refresh emails, David for instance has not been at redhat
for a while now, updated that one at least :)

On Tue, Dec 01, 2026 at 01:51:32AM +0000, Eric Curtin wrote:
> From: Eric Curtin <eric.curtin@docker.com>
>
> This is a continuation of Ryan Roberts's boot-time page size selection
> series [1]. I have rebased it onto v7.4-rc5, folded in the feedback from
> the v1 thread and Ryan's v2 work-in-progress branches [2], and split it
> up as Ryan proposed. This posting is the core: the PAGE_SIZE_MIN/MAX
> infrastructure, the mm and kernel changes it needs and the arm64
> implementation. The conversions of individual subsystems and drivers
> (fs, net, sound, drm, block, ...) follow as separate series to the
> relevant maintainers; they only depend on patch 1. Ryan, I hope you are
> happy for me to carry this forward; shout if you would rather post it
> yourself.

Thanks.

Speaking generally, in mm we expect people to gradually build their way
towards larger changes before we'd consider more invasive changes.

I therefore wouldn't recommend taking a previously sent RFC and re-sending
it yourself :) This is obviously even moreso the case given that LLM
tooling now makes this kind of task fairly trivial.

This work previously got stalled, as I gather (Ryan can correct me :),
because drivers also need updating to reflect the change.

So it moving forward would require a concerted community-wide effort, which
given on-list volume in mm and more generally I can't imagine is likely to
happen any time soon.

Finally, mm is in 'firefighting mode' [0] so we're not taking major changes
currently.

--
Cheers, Lorenzo

[0]: https://lore.kernel.org/linux-mm/a2f584f6-e382-4876-aa6d-d5a34de6ee59@kernel.org/
