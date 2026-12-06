Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520607;
	b=lxbCS+3e6JWJ5pE6C0GYYjttgh8AL89S4gIx1bFLO5HLaREpgS+G9SROoR6MM3XlG+Sj
	 YAvY4gT48ZwLziMtp6U1zYmHNffKSTzM0/d7jU2X9HGX3L04SGWr5OozF0QBHoH6+isME
	 d58fsz52nhkyMFaAwLsbex+D3P7ZuCQC9Eg9NVOQh1TUglCQqSNsrLvz+qBk4TxiZH7Ab
	 ow+vU0nX/xZDgo+UPunTImlrT9FnPGDg4BV4QR/ijaOOkfm7bZg6GDzmmg4nKapUJEAPQ
	 +esynR2cE53MQaWD8IB3o/ns08zFmKlw0NT8TSKiqLCPsoVWdy4yL2dgfbYzW3ahq2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=mHN1hH1z2CnjjDGsZPjRS2+HAGx1l1g2ZZTXlF2Duio=;
	b=cgMVI09ADw7Pmh0fry3+/eVKdxp2A/WC5+cvrUg91TZ/NkLiAMFrf8QaD2HnTQPB/V+C
	 tk7RCXB7y8ien8x6TAA1JDM6HKNbrNqe/+roqTfKLgoWjsdaJP4hHsEbguCW+ztMsQwFn
	 YziiJq8EENbM1DKh5ZhhLF5EH+vlIqPpOK6mQ8TnnPgeGOmk+2uxeXTFKWkT0yk64VqDc
	 v39AvMb9gGNnkPo557/4wR5xXyM7rhLvuKs2NZKgjElKTgdJKtoOFgjWRLwEzUd6Jkm6P
	 EEaKCCXwIDn4LrMErXgKp8oBlX9qSqMEw9ZzfDGjSHd95sVy7+zwX5OCPZ5CWflrQXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQzkPiUc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F160606A31F
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 01:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQzkPiUc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05A11F0092B;
	Sun,  6 Dec 2026 01:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796520606;
	bh=mHN1hH1z2CnjjDGsZPjRS2+HAGx1l1g2ZZTXlF2Duio=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XQzkPiUcc8qynQgi09zPrs3n7ptgef4askdgP5HZEObW2yRP/7K6MTAhPuQzvTtfb
	 2Fg1h2zH0hJNE0cGlwtJS/w+0ukpEVfsC3n3Ur7ynOlf0mKH31vUxyIitMFurThhA5
	 Bm8R9xFPSvpTcK4F7E9Gg6jWPD6Z3SGmp/nQkghmYrOoHDI4RO33blU5yL8F13+79t
	 VtQOalvXrkB57K9ym+xFGuneaJ3DTx1iQY1UhGBp6hKC+Zqphdtty6lVFAHyFcJ05n
	 TUSoCLrVVYE/HzSnLXaUJSXICKNa/9o6D2cTiJhir77hmy2Ois+SF/mom+YL/8cuUY
	 GaswAO4Cqn2cg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BC33808236;
	Sun,  6 Dec 2026 01:30:06 +0000 (UTC)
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
Subject: Re: [PATCH bpf] bpf: Clear rb node owner with release in
 bpf_rbtree_remove
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179652060541.2428268.15911986840440431276.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 01:30:05 +0000
References: <20261205184820.667739-1-zhenwenliang@google.com>
In-Reply-To: <20261205184820.667739-1-zhenwenliang@google.com>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, kaitao.cheng@linux.dev,
 chengkaitao@kylinos.cn, davemarchevsky@fb.com

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Sat,  5 Dec 2026 18:48:20 +0000 you wrote:
> bpf_rbtree_remove() clears the node's links with RB_CLEAR_NODE() and
> then sets node->owner to NULL with WRITE_ONCE(), which does not order
> the two stores. On weakly ordered CPUs __bpf_rbtree_add() on another
> tree can then see owner == NULL, link the node, and have the late
> RB_CLEAR_NODE() store make the node its own parent, corrupting the tree.
> 
> This needs verifier-accepted programs that move a refcounted node
> between two trees; the corruption is derived from the code and was not
> reproduced on hardware. Use smp_store_release(), as bpf_rb_root_free()
> does and as commit cb339ac61d72 ("bpf: refactor __bpf_list_del to take
> list node pointer") did for __bpf_list_del().
> 
> [...]

Here is the summary with links:
  - [bpf] bpf: Clear rb node owner with release in bpf_rbtree_remove
    https://git.kernel.org/bpf/bpf-next/c/f5375c98f803

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


