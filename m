Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659484;
	b=yN/iocOeFtbpBw1E8GIgn5C1Jk8O5rFVrkFp54W/D/2XKjKqTp1cuiY7tbPnf6Epw3B7
	 6zb+4WKATfFq0ZvgoV37G7WKy5UJ3BTKsdkbjhMnhQugPRwhKZ2JSuD8uPvhKtXAm+SFI
	 39gHMLNKxBBz1sWr6NgtaFBL+GCnDdk/aDvuVazWTeMqNP6jUFww7tP5YMordAA+gz2uc
	 PbgP2DI5/Nwm0Z9XkfNnA+dTBbUfEl88QASKC5SOO3zPKgy+ljyYzkLbOfDzDgh5yrzzx
	 MiGTNXgNCD74039xUw86KEKcK6e2l5u/J2fQHwnyg9NWGDWJElbeCMX4cgn8pPA3UXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659484;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A1DvePFXsjl2WcI52a4twTIW3amnSVnxXPs7ptZsxtc=;
	b=Eaj9eFCIkWUx/3m5JlNG7sZTqKBKMmtQF8EzPocb/xgd0OxXOU0IlP8ZZ4v5i2jVfrpB
	 xpIfsTJCygeJ9KOmbndh4nCpfpD/SI7Er97O2WP5Tg8zTTGt2o2jEmPplcZOXRNekTWTn
	 dEfNlYZpJqDsftpFeIELxrzqn3IL2m8vrXUGc9gxG5UQd2cC1v3kPk0A919Fm4rF3G9AD
	 +1C9n0rV38rXPq4GyQ5bOGYH6HeIQVudtyuX183+4V9H4G3Ps88fHFhUWj5/wgpQOHBrM
	 d+gdd9TBCpOExO+dB+M8aCgUwwXYCW4Dn3wRv0BFKNizIRITm2NOUP3Lt7qGgNhOxyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foO5+j+I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A98606A31F;
	Wed, 30 Dec 2026 19:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foO5+j+I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93DE31F000DA;
	Wed, 30 Dec 2026 19:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659484;
	bh=A1DvePFXsjl2WcI52a4twTIW3amnSVnxXPs7ptZsxtc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=foO5+j+IqGFbbVgp90PyHAStijWNg1aoGYXQ8NyNG1AYDw+4WrlqB7NPQfDOSc/PE
	 0nP2QgOiD0AwU2VX7tvvn20pyzCDzufVAG+pmW7ENlsKEDM+w+HzIw3mY9NHpMcx2N
	 DHj5s9rUPQqDxlL9oN2qPXgEpKsRYweSoWNaXD2OAmS1OGK+TQCEetfb5qi7LYxtkj
	 7bV+T26j+7eZrqCHdIIxVTOI1L/sZeyg0noBW7Th/DNoR3eZfrTO18t2HX8xtLLxje
	 xSPzNvX1UbNbvDb8C5T9aiWtS9HpPBdykzGw6thO8KjBG/vKfB94ArP75BRkhQ65ha
	 z64qA6AcgIW2g==
Date: Wed, 30 Dec 2026 21:37:56 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Anastasios Papagiannis <tasos.papagiannnis@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Alexei Starovoitov <ast@kernel.org>, linux-mm@kvack.org,
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev
Subject: Re: [PATCH] mm: Build remote string copy only with BPF_SYSCALL
Message-ID: <azVdlLsVccLE-bxc@kernel.org>
References: <20261230113900.536865-1-pmenzel@molgen.mpg.de>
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
In-Reply-To: <20261230113900.536865-1-pmenzel@molgen.mpg.de>

On Wed, Dec 30, 2026 at 12:38:57PM +0100, Paul Menzel wrote:
> copy_remote_mm_str() and copy_remote_vm_str() are only used by BPF
> helpers, and copy_remote_vm_str() used to be built only with
> CONFIG_BPF_SYSCALL. The commit adding copy_remote_mm_str() moved the
> code and dropped the guard, so kernels without BPF got unused code.
> There is no other effect.
> 
> Restore the guard, and cover the new function and the declarations with
> it.
> 
> With GCC 12.5.0, this shrinks the text of tinyconfig by 400 bytes on
> i386 and by 512 bytes on x86_64. For use cases like putting Linux in the
> flash ROM chip, that is a win.
> 
> Fixes: 69d38c792c53 ("mm: Add copy_remote_mm_str()")
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> ---

-- 
Sincerely yours,
Mike.
