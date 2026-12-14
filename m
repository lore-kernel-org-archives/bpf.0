Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.187.191.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264513;
	b=kOMGaibx4XO5AB2lCAPiT/WE1SRM4I+7w3jcY8Zzl2EDS59A4X5FTaCwpLDka39BVOFi
	 WdHDBUL63k1of38DRh0PPQVf7DP8Lx6rge7MkByw/L8Ck0+6goIHnJvO8vH8VCmWQQ216
	 YM6K6PZUFVtiHEXUvVpBfJOp0XU42pSqOoUeAB+QEikCYZdv1U4myc07VDB/EHqXrD1kf
	 7rbBc/XcS0O02y5KWV5K9BVf2VjwLpUOlUTGM8/DKgL+8ucZZgHOUb1JhPUPDPwGw4/83
	 FEhrnK9y8RkBNdN9kH2HH0mX8N25O03iAD1EEi5U7jU0y0lkCQwSl8qsdRFUtDqImVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264513;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Emacs:Date:Message-ID:User-Agent:MIME-Version:Content-Type:
	 X-DCC--Metrics;
	bh=LhP36PSUrehLX8FJXFMURkNz+2uZIahAYnBHpqLHO0U=;
	b=BgTrs2GhsFNBOlSPqp4ltbD46Vd/1nZq3klrO08mOOGmdxTPdTab15j4fB6obnozZlbT
	 hR015YGG1REgwFxrcFoYozhLcun++5ioYR12nTKfivMf8oEAi0mvOzuxh/rz3ilkxIXWZ
	 UXCD8+AaY58fp4rQDxeQTp/bEeCINgoSRZMaeP2sLWbGKDrLE8nzMuKzcCdzl4GTY5XSM
	 FxnB/aQ9CWg4PDizt7+4v5qrT366HxXEPABR4BVCxLzgyu9NxxfSB0xL2yPQl5UWmb6rs
	 eVHNlNOWZksgOSiZATAT6gakdPQl23N5C9pTc32bz1st02U7/uysX64Ene+1pJy0oyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=esperi.org.uk;
	spf=pass smtp.mailfrom=esperi.org.uk;
	arc=none smtp.remote-ip=81.187.191.129
Received: from mail.esperi.org.uk (icebox.esperi.org.uk [81.187.191.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9BC606A69C
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 16:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9BC606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=esperi.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=esperi.org.uk
Received: from loom (nix@sidle.srvr.nix [192.168.14.8])
	by mail.esperi.org.uk (8.17.2/8.17.2) with ESMTPS id 6BEG8KKg004315
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Mon, 14 Dec 2026 16:08:21 GMT
From: Nick Alcock <nix@esperi.org.uk>
To: "Can H. Tartanoglu" <can@tartanoglu.com>
Cc: <bpf@vger.kernel.org>, "Jose E. Marchesi" <jemarch@gnu.org>,
        "David
 Faust" <david.faust@oss.qualcomm.com>,
        "Bruce McCulloch"
 <bruce.mcculloch64@gmail.com>,
        "Alexei Starovoitov" <ast@kernel.org>, <daniel@iogearbox.net>,
        <andrii@kernel.org>, <eddyz87@gmail.com>, <memxor@gmail.com>,
        <martin.lau@linux.dev>, <song@kernel.org>, <yonghong.song@linux.dev>,
        <jolsa@kernel.org>, <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>,
        <alan.maguire@oracle.com>, <acme@kernel.org>, <nathan@kernel.org>,
        <nsc@kernel.org>, <linux-kbuild@vger.kernel.org>,
        <dwarves@vger.kernel.org>, <llvm@lists.linux.dev>
Subject: Re: RFC: vmlinux BTF from clang -gbtf, stock lld and a libbpf tool
In-Reply-To: <20261213085513.64b2f4e61a8e@tartanoglu.com>
References: <20261121205803.b46d9bd1a88c@tartanoglu.com>
	<87fqwmspyg.fsf@gnu.org> <87ecc6fjvy.fsf@esperi.org.uk>
	<20261213085513.64b2f4e61a8e@tartanoglu.com>
Emacs: ed  ::  20-megaton hydrogen bomb : firecracker
Date: Mon, 14 Dec 2026 16:08:20 +0000
Message-ID: <87h5gfq1zf.fsf@esperi.org.uk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-DCC--Metrics: loom 1102; Body=23 Fuz1=23 Fuz2=23 rep=100%

On 13 Dec 2026, Can H. Tartanoglu said:

> On Fri, Nov 27, 2026 at 02:07:13PM +0000, Nick Alcock wrote:
>> the deduplicator also
>> avoids emitting forwards unless no concrate definition is visible, and
>> by the time it emits anything it's already seen everything there is to
>> see.)
>
> Nick, the e1000 case shows why it helps to keep the definition before
> we get to dedup. The old compiler emitted only a forward declaration for
> e1000_shadow_ram in e1000_hw.o, even though the definition was available
> in that translation unit. After dedup the pointer referred to e1000e's
> different struct of the same name.

Yeah -- that's not a problem the libctf deduplicator has, since it
always uses full structural equivalence when deduplicating: in the case
above, each TU had a distinct struct, and libctf's deduplicator would
not have unified them. (It only unifies a forward with some name with
same-named structs found in other TUs if all structs with that name
across the entire link have the same transitive definition, or are
forwards.)

> I've changed Clang [1] to retain pointee definitions by default on
> non-BPF ELF targets. BPF keeps its pruning default. On separate kernel
> compiles I now get full definitions for e1000_shadow_ram, ahci_cmd_hdr
> and vring_used. I haven't checked all 132 forward-only types from the
> original comparison [2] or rerun the kernel with this change.
> 
> When a translation unit really has only a forward declaration and two
> other units supply conflicting definitions, would you keep the forward
> unresolved or diagnose the ambiguity at merge time?

This is where the BTF concatenated-archive thing comes in handy. The
libctf deduplicator emits a forward in the shared parent and structs
with suitable definitions in each child TU (-> module) in which they are
in scope. (The kernel-side wrapper that calls it would scan for such
child dicts and complain about all types found in any of them, since all
such types are necessarily ambiguously defined, and the kernel doesn't
know what to do with them.)

> I'm keeping the compiler work separate from the kernel questions about
> post-optimization function signatures and final DATASEC offsets.

Sensible! Among other things, it's entirely plausible that some users
might want only the former, since the function signature stuff
(particularly if combined with Alan's inline stuff) might hugely expand
the BTF volume, so not everyone might want it.
