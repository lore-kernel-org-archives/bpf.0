Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006686;
	b=2cY3JVcsDaeAxI4Icgm4UTHjEPvXsyBa27aGWSZo0FH8uGWpAF2Kxd5i3vmOLgoKV3Pf
	 mFOX9hz57TZSKoKi27I0GFPdyA8HM39YMFeZYaiZhmcGpqnPXCYFHYxgXou5GcJEarYw9
	 m0TcWFlgakoM+gGppp3yDPKMqFq4CTKFxVWPevUekE1uPp1Aj/U0+qGGUQ3/rZ5InDbW8
	 VfoBckCgCpYJDCYehPNOhRzi+C2j6XyzTQFgltfI8TO6bHcWKcnpLEmN+imkmims7XQNu
	 cSmX7jhOua6qJMeojoHney4DoRk787az+jJz7yS25u7++x1vqKO5EASGi7Ind1Xuvlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006686;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=BZS1wjbpKL6rCdTTDB5l1ypudpKbQZwQNpCsM6EkjuA=;
	b=nns7bJKpp8gFZ+jxtt4UwnQPwVEpYq2fTMGVscvdhCs/9N5zn0UzBu7ZQFdiOTbU0bsu
	 G+HBpbcYfbzZXD2W3Az+fKAfAoq7Lp2azbsalpiwvQTo8U0Aer+HSOoZJBYDhLe/Pl96c
	 4zOLCMC//LAJt9XrHqqqT0ALfYpmqmZa4Kie6ZOv2G+TQA7O6Jk5NF7IcQwJ234JB7lIS
	 W6XXKV2nakpN+yH6lTK/0XM29XHm0sW4nekpUmzNwWf+kmoGYxu1S6Xh02OxnmZ8BHEsQ
	 a/aiLEoaPAVDAZNvm9PsHqvi3qz1aMsqqOYdorGUWZUloRwRs3Zd14svadaWKQqa6RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Anetaf7K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDE8606A325
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Anetaf7K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A44B1F01562;
	Fri, 11 Dec 2026 16:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006686;
	bh=BZS1wjbpKL6rCdTTDB5l1ypudpKbQZwQNpCsM6EkjuA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Anetaf7KonBPzaTojj9Uj3fad7TtBBsCyqpjVRWBCT6690CJOClp1bylXOpfEULEl
	 6vc+z7BnoLD6stJ9iyULcFaOsXCtRfSJht4i0xVLMGtQhLkf4t4KhSG/F6JC60nHvd
	 mlDNNXJzNMMRW7A1DI2gapGAVBbL3ZiJGELWEVIx+Vp7y6CHO8M7TTqZjoZzgs8XyI
	 /1cRTzQK91L333UBsUXzBa7OsRMqGck5T4itWOwmykJWGvxJlNHzv5UB8J8AxGvYTP
	 nUg578VpgVEu0KVxkldqNdWpGIghxY74ZlI3DDJY8pLNhLo47RLWfW2sbS4gHiyDSd
	 kPIR9gND0FV2w==
Content-Type: multipart/mixed; boundary="===============2876063073487641536=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <59808fe126e92b679932ccadda8cbc75e7c04dd2b556ed20f4c8430688b37beb@mail.kernel.org>
In-Reply-To: <0ba733cd6b577538a96aeb7a01e19743dbc321f7.1796973424.git.memxor@gmail.com>
References: <0ba733cd6b577538a96aeb7a01e19743dbc321f7.1796973424.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v2 10/11] selftests/bpf: Fix stack_arg may_goto test for JITs without unwinding
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: bot+bpf-ci@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 11 Dec 2026 16:31:24 +0000 (UTC)

--===============2876063073487641536==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Fix stack_arg may_goto test for JITs without unwinding

TL;DR: Commit message only: the Fixes: tag points at a commit in the same
series, so its SHA may not be stable. Consider folding this into the patch
that added the test.

> selftests/bpf: Fix stack_arg may_goto test for JITs without unwinding
>
> stack_arg_may_goto_timeout_in_callee expects the callee to be cancelled
> when its may_goto runs out of time, so that the tc program returns 2 and
> the packet is dropped. The test is built for x86-64, arm64 and riscv64.
> The riscv64 JIT supports the timed may_goto and stack arguments, but not
> bpf_jit_supports_unwind(), so a subprog cannot be cancelled there.
> [ ... ]
> Fixes: 16a4ef70ff73 ("bpf: Cancel the program when the time of its own may_goto is up")
> [ ... ]
> Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>

The Fixes: tag points at 16a4ef70ff73, which is part of this same series and
added the test being fixed.  Since that SHA is not stable once the series is
applied, would it make more sense to fold this change into the patch that
introduced the test and drop the Fixes: tag?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48823654858
--===============2876063073487641536==--
