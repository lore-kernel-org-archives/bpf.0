Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006690;
	b=qL7MfNXOT40rX5qgBtyPZc7CYjHNsCr9/zHAx58zHSju88WU/obhEH+ZWtRs50vsk2zt
	 E54ICbmwkVa7+WypX4kFgX4QlHJ7k5BKCFDIJVhmFR3hjxvPhbhnwUOYCjitvW4g7rGOp
	 TvkiFHABAu6lXetluylWr3ULEpfJXE9R5ubLbAjXf5hh+ueOwKqSavEq9twygz6sxPkWe
	 vfVaN14ni6T4j7cXzm6CUxMdOq4qDMa5BG9eYU0aoUykE7oJWKaxLBwY5AQa24cqfp0iK
	 2O6Mlzhj4a67sAL2pRn3IIiaPf/El/cD47cR2jq5I6Y8AVRPOPxpDUZog6Jfe7WMJGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006690;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=NqKyEZO10bS0dX/2zedWy1zggWEkClZ6bp6cTsThc7I=;
	b=Wo851+w22heXdDBUh5nE6FtFxpaxYaJ15uYdEwgZPIjlTVdnQvdF6hM1yfLJmtppBFiM
	 cM3KVBrzVRGoMaTlVFaDrmUGkTlBT9NUVwKGFngG1ATeBbOp2u17WL7WGHdsJKWuyErMu
	 M6jItdkuQaSYxDHj9CkxdkX2kG8HlVMaBzJh8de/KEq/t5jo6Hf6f7cVKPfQrrK8uirrb
	 1iN/DCZggbey0X86pdpPtRtBFNbHLAKIB/NPVvvecUqHwV5k+Q4ViHjNjFTGtXEf05Dnn
	 ghlUHYyZD7sV8XfugaPJ4Wfn+3Xl/318fJ9tpkt9g5ytNqp+05esDQra8HgZoHjyZlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xi0gumMh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3635B606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xi0gumMh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 215601F01563;
	Fri, 11 Dec 2026 16:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006689;
	bh=NqKyEZO10bS0dX/2zedWy1zggWEkClZ6bp6cTsThc7I=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Xi0gumMhTDSwTTRE9PrrUsueMue+pmI2URqRt4RgKaZemNaCSsB1m2uQzBf4iJTu9
	 bM7afc2rWyjsC34eOW40gtPb8+s3M1bazhTepB0ma87L2IwUF+AhFL6xPG2Ad+NjGC
	 nsweBi0Xf/6ElUkk2mRN/hWppReCbjFOUvFGbsukZTfGaBjAU2/jTA/MM1sLFi0n9b
	 T8oJcgBatmJ+7P8vEMiFJmmAMh/z+pqbuyE7po5UJjMSRTa1rsE3+Dk3IV/Vn+tz3K
	 nTAT4TIwLxu098OxK2Yc9amiwWokRxfO+GBSGEOisRlE2NAfcGOwwGY82Ui/F7SltY
	 8ec+EwrvUzkFg==
Content-Type: multipart/mixed; boundary="===============6934611910495304886=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <721b3ae5ab73656596208b44fceb8c311c2cef0a3889b437d1376f24f31ff0b5@mail.kernel.org>
In-Reply-To: <17d3b877820d993b91d1b404a9ad43cb6820acbc.1796973424.git.memxor@gmail.com>
References: <17d3b877820d993b91d1b404a9ad43cb6820acbc.1796973424.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v2 08/11] bpf: Drop the unused state argument of sub_no_slots()
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 11 Dec 2026 16:31:28 +0000 (UTC)

--===============6934611910495304886==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Drop the unused state argument of sub_no_slots()

TL;DR: Commit message only: this pure cleanup has a Fixes: tag, which could
get it picked up for stable. Suggests dropping the tag and noting "No
functional change."

>     bpf: Drop the unused state argument of sub_no_slots()
>
>     sub_no_slots() takes the verifier state that made a subprog lose its
>     hidden slots, but never uses it. It only sets the groups in no_slots of
>     the subprog. Remove the argument, and the part of the comment that
>     describes it.
>
>     Fixes: 61b90f8c27ec ("bpf: Let hidden slots follow what a subprog does for its caller")
>     Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>

This isn't a bug, but this change does not fix a behavioural problem, so
should it carry a Fixes: tag?

The unused parameter has been there since 61b90f8c27ec and the patch makes
no functional change.  Stable and AUTOSEL tooling select commits by that
tag, so a pure cleanup could be picked up as a fix.

Could the Fixes: line be dropped and the message say "No functional change."
instead?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48823654858
--===============6934611910495304886==--
