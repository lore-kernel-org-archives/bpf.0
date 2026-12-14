Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264360;
	b=SDFR315PDttgevTmLVOo4Zs9AKeZH7sZ166yOnbB0n6MscCh/xo9idPAw1lRSifY2f8Y
	 y+ddsVg8frCHhgx0loB+/E5qXWCercoFmvPbuSAJPoQM+kO2M0PrCQFkUuZxoOBE8ulzS
	 P29smJwIr+g8xSr34BEH1va/gv3wMnyQOZ2lVklGr5uOWLuHy1uw7RVAeZzyCMAli+vBY
	 hJ6+FbHLojWgtaLyyaizsRzM4/JgAdQEq8Axc6lXtNdzKZR5vJFYKEmC4x506675/qbh+
	 gkjWAnrYMPJzSU/kGtP55hUuZAvv8eABx57ADMg6KywFEZQLhExe8U5sSCKugOZ6ehA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264360;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wVFoRnDZYSDRJ85PLsRzhmplYAXyTpp4HWrUPfQL6v0=;
	b=DK7v4LgFUSfI3u5IoUg9PxFwvRwX0//yNW4mMMpv/wSMYR21eKI5Q04D04VwlfvwFqHN
	 ZdYbXQvqqN7fe6wX5pRnr+QZimjmo3IYVBLAAehp7vs8JE9Wl/l1uyNROHm4SoKFQPCLj
	 MDJSEgJaZkgDJKLNHJNEuOGVxITGkmdZZQboEWkoJUhwWojSqjrLJ9rMGDBR3JnvbGHLf
	 7+YeLrFKb2OB/nd6kxRNrqUueRTm8wFChhpo2ZUsUks5WoSEEQZRzEKV+PMoOAknxTFJj
	 QkOqMHAnmKAKgED5qgEqxlqXMfnHg4EqeKnjCftuINx5R0AL/BOSqe9rQmV8+fPtC/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MATF+7TY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE24606A32C;
	Mon, 14 Dec 2026 16:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MATF+7TY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 772471F01564;
	Mon, 14 Dec 2026 16:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264359;
	bh=wVFoRnDZYSDRJ85PLsRzhmplYAXyTpp4HWrUPfQL6v0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MATF+7TYJEMxOeW2r4nhMw1A5ngRGj/JwHlAmBtAgYLAierI5oud7xhY8Qre91c8P
	 ywF+rSc4ZDy0Dikuk8DgTzNy2BtIjXfipju2h0JTFb4NfTgErKq8qj4XiQlQbDjChi
	 9Zq2FfgDLITzUj4WuHWRJbN2DrpDTgAFJvTKdi52Y+0/FeTiLtgC8SVg6aKAabOX/U
	 xwGPfCAwt6Izgb9gpZqPwj58xIC6JBYxiY2PDPKrFiReVOUR/ph5Db9u7SsjBRcJLx
	 1kvCp9EfXmIYWALU59/QGQqnEjf0lkykGz8vsnE1m8udYeeAfPxnAoh+DmSfTrJygm
	 8rTDSzyMKM2Cg==
Date: Mon, 14 Dec 2026 16:05:53 +0000
From: Will Deacon <will@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>, bpf <bpf@vger.kernel.org>,
	Networking <netdev@vger.kernel.org>,
	Ada Couprie Diaz <ada.coupriediaz@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: manual merge of the bpf-next tree with the arm64 tree
Message-ID: <ayAT4fGf1ZAq5Pxn@willie-the-truck>
References: <ayAPBqgTKrRA8nLB@sirena.org.uk>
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
In-Reply-To: <ayAPBqgTKrRA8nLB@sirena.org.uk>

On Mon, Dec 14, 2026 at 03:45:10PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the bpf-next tree got a conflict in:
> 
>   arch/arm64/include/asm/insn.h
> 
> between commit:
> 
>   91df52e0ba0a9 ("arm64: insn: clean-up memory barrier types")
> 
> from the arm64 tree and commit:
> 
>   5e78ba604d50e ("arm64, insn: Drop the unused outer shareable barrier types")
> 
> from the bpf-next tree.  This kept Ada's version of _MB_OSH, there was a 
> case statement referencing it and they're both cleanups so it seemed the
> better side to err on.
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

Ideally, changes to the arm64 instruction encoder/decoder logic would
go through the arm64 tree, then the bpf folks could just pull a shared
branch from us. I don't think this was stuff was even reviewed. Oh well...

Will
