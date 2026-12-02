Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221319;
	b=dLGKTUjou2Awz7u/ZjV1kJh7g0zFwd3gXGFTHyeQc/LUWl1cR4pwBxlI3zWQfZC8MMhh
	 NR5S8opv/qmDch1u/DRNy3208sy2Ng1Nj6bf8Vls/3oUV5Cv5f46z06m5zhrVnJ9zT8ay
	 DUnYESDr4Q4NEpGCaQpeV5vJbAeD5qH9BdGsP07haJ6q5/GQXISG6RBkp7VAxfO2DrGpo
	 mOYz3b7sYEuvi05eBkF53qY5pfPBnISQPv11kJ4iMh2otCIJjeiXFJmdm7HlosOrng9qg
	 BBwMAY8efeOLHJLjBPDEA1I01MWRs5o0kxsxam0KyyWvT3aKINj8yJzeNvn95DGoOxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221319;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E7bfMJLwUfptwnwhSHEOREfRGkG/qNFj7O4w93dv5Vg=;
	b=gZxy3dxEJe7hSsh6vXNARI98dcAb0D7DhAVQ4cH2Ovr5afI0W7+No+sqLU4yL3iIINAK
	 CAYgRhI25oTLRETd2ZP7XxRU8Gp1sKdscRoPSUcu/fJQuGigLYMfoSPFSbQZHN/8t8ayJ
	 Ie9c0ou48Gn98JoMw8kJCauMz5OFWD757XaUHkcJnM5v+12rNReUhKGCs0z+J53BiXRog
	 vXNp1TdufVsyiXEOOpSCll7Enxg4nCb+xylnvUtqdwzHWNsovtKms5AEhFLRn4Wo9HD45
	 5IMNMSlaHT0vHHEbBvj/k7ia23DuVtaqYF2jqEt+36r0ybDDi8soBHGojPc1daocChw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TTRc/5eL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80055606A325;
	Wed,  2 Dec 2026 14:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTRc/5eL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F7EF1F00896;
	Wed,  2 Dec 2026 14:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221319;
	bh=E7bfMJLwUfptwnwhSHEOREfRGkG/qNFj7O4w93dv5Vg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TTRc/5eLom2Y/7EGjDJvY+ypnoWSEa3pz83WJkIrnbnxE1DYV90+p77LfIYEbM5mo
	 wMaIjiMxkfcLfqhswUJO4LRpMRev0Tl/sw4TmsJVY7sqcOjYlQKJZJuMHaelVagSSy
	 gPpyYmmQ6Ka0RJKZmO6ObdhL3LCH0OSWIJJFRTWtU3jY3fiA/tK5TtP+N9h5w9TIAt
	 kEIDfVDvN0t1LIIdElfj16TcyJTJNiSbu7L8vPEjcnebK6AstDELPOmPBDqHsSzNuB
	 MKzQvSRwbHYwrT6GtNuf9yxMWnuWz7f/0jEwxIVgMcapfv0sG6yi333DoiX2mMI+uz
	 oVLA9C68/PSSQ==
Date: Wed, 2 Dec 2026 14:21:50 +0000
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
Message-ID: <axApRCAN3QUHmEUA@gremlin>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <aw6dC1gQL9qK9LDK@gremlin>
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
In-Reply-To: <aw6dC1gQL9qK9LDK@gremlin>

FYI Andrew, David:

For the whole series, or any resends of the same stuff from this person:

Nacked-by: Lorenzo Stoakes <ljs@kernel.org>

--
Cheers, Lorenzo
