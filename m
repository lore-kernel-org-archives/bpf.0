Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158808;
	b=cTy+WRtyQ0xceVLPzZPvKz9pZWAC6pDqMIUkB2BW1723ldXqzLHMVewMNHxannh+5+gt
	 1SJKnOuK3o6/2YbuRD1mE8STFufRiPHfrOWoT8WFAxJ41h8PsdsfA3KoT2u1jBC9A7PxQ
	 K4C2JbFbNncBlXy8uYxZnOcVP2dSruPs87frZ50/xuq8VwLqtB3ZdU5Z0wAX2NvU/fUOY
	 5wKBrujR2IjG913qZmk0ZzB2+Wqr5IWzxCDRMtxClKJ+MR7OfwQ2YkvNxYCDta/C81ouC
	 79+10TEZ37J7hKoN5IcI20wpyhfg+1U09m2VZQn5gFNLSmUkIeyUNac0LVXH3MMp2Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7gHbYKxTUErQVUMSEuCBhx1ffQHUWoMLd6JbEwdDaUk=;
	b=BiYdFq2pkhM4Lx4/ZPiG23vfaV61LFXaUrfJmLT69yQtugchuC/509ChcxUWdhDn1e+X
	 YTZwFfRDKa1eNDJvlGtHmBiEPKexHj83hQabdAE6FhLxVwP0eoDQOqYwbw9mnjTsu7J+L
	 a0OlMYS1JoMqdbMk2Fzuk5GHUsuKFaVUIp7rOxMBtzTgMNbAhpAc8W9eWvukiTplBKDWO
	 OhdF2E5CNZalNNr80EYE0IExODDsoANibFyFdIzIKIBqPQsJFr7MiRqbak1WJX2PpLmlx
	 7cOk8Uf3Wo75aS42K0782NGnTCB1iR4TZzgfmvPi8hdyo7JOgBR8s++suSbjnOf63Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SA0OuI+h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C400606A31A;
	Tue,  1 Dec 2026 21:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SA0OuI+h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4E0C1F000C1;
	Tue,  1 Dec 2026 21:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158807;
	bh=7gHbYKxTUErQVUMSEuCBhx1ffQHUWoMLd6JbEwdDaUk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SA0OuI+h5ZZlj7cmW5qxUBIzX8JV6afzZ/5P9OtZg4eAdfLAnwL1/Gi/LeNFnRjxw
	 jc/Bdlj4CLI+TA9/dTvHtBFqcPog77GWz4gEDYRFWyeU4NSxQjuGTnm5rt5FP1VfVS
	 jJsl3/iOzuhzOsP7V0HFMSK5EUoked/P+V3Y7AflNFnEh/eQVhDkGXMzbqd+zQFqK2
	 tke0Zjma45pozqFrhQsGtprgn5aVnLdtbaSaDXMGjGJAqYY2h7pBpHmh11eaVC9NTI
	 AsWEEXt7tDfz1crsKWzZmNY40b163LoxSo3dmSIBkZZCPBjse0igzSIdhpRqyPPHWv
	 lLNqWB2spZXEg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE8ED380821E;
	Tue,  1 Dec 2026 21:00:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH bpf-next v3 0/4] bpf: Support struct_ops in light
 skeletons
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179615880624.1005000.10226707826500192905.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 21:00:06 +0000
References: <20261201-lskel-struct-ops-v3-0-057f3d23ac0c@google.com>
In-Reply-To: <20261201-lskel-struct-ops-v3-0-057f3d23ac0c@google.com>
To: Siddharth Nayyar <sidnayyar@google.com>
Cc: ast@kernel.org, daniel@iogearbox.net, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, qmo@kernel.org,
 shuah@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, a.s.protopopov@gmail.com,
 gprocida@google.com, nkapron@google.com, tweek@google.com, mripard@kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Tue, 01 Dec 2026 17:33:36 +0000 you wrote:
> BPF light skeletons (bpftool gen skeleton -L) compile BPF object loading
> into a self-contained BPF_PROG_TYPE_SYSCALL loader program (gen_loader)
> embedded in a C header, removing any runtime dependency on libbpf or
> userspace BTF parsing. Currently, light skeletons do not support
> BPF_MAP_TYPE_STRUCT_OPS maps or BPF_PROG_TYPE_STRUCT_OPS programs
> because preparing a struct_ops map normally relies on libbpf parsing the
> target vmlinux or kernel module BTF in userspace to resolve type IDs,
> struct sizes, member byte offsets, and member indices.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v3,1/4] bpf: Support struct_ops with object BTF
    https://git.kernel.org/bpf/bpf-next/c/466ae6570ce8
  - [bpf-next,v3,2/4] libbpf: Support struct_ops in light skeleton loader
    https://git.kernel.org/bpf/bpf-next/c/9fb39c4ba9cc
  - [bpf-next,v3,3/4] bpftool: Generate attach and detach for struct_ops in light skeletons
    https://git.kernel.org/bpf/bpf-next/c/788d674512f4
  - [bpf-next,v3,4/4] selftests/bpf: Add light skeleton struct_ops tests
    https://git.kernel.org/bpf/bpf-next/c/beefc3ad9093

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


