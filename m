Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179215;
	b=Ha0XWDSyLHgKdzmE+g4NysNOSA0ra9yI6laMR4L6nJRInSegXxhpVToR/OLdSZr//IzU
	 lf1SRmoWeC4hnekAtG+A8lr2x8NifSalF3ygD47LDs4D4jdxM/7F8rcmgQ/hIHRwieIwx
	 o2yTA1bHIe6arkdRzX3rLiqOCw6TxLk7cOOmp+7qj48ai/gmSd4vvUGAOU4ni/UZ+YSsr
	 0iOvy/MN9D4dI1ilSs/8jkR8rcZgtoJXr8AHZa9mmvSysMjdBAiW/lq7v/R7wH7bb/kE9
	 4PPu+yACURMMoofkZbNEmTqxiSErWGA/FjVmBpZQZNUUVLcrdAIqFffHjHUOEyYK9kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179215;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=3tE2XkEP8NxlSCzHWZKWgYZplBXVOKMOUVMxMMmqJUI=;
	b=VKsclIQVKwnCKwJS3kX45PNRv0iv50oNTk8J0OVBOfR3Ho4ZNXDNkUVM+qLIuJOYNABA
	 Tc7QW9amuyj0/HGIOdEdaW8YVPZR4j97CiXkpUNnQoF6wc9cTPUGGat1bz922OwFO+eLs
	 LfnOWvxaOs6z2n69Nfjtner4EJVUU2gEoHv2dBnezoz3B/yBl5DrmpH0dPfVWn1Ghu+KC
	 a5oy7h1dSsp7WyshujHbL0FZsFEfxu06iAsqqV66LvSCSQ09vYVK6iIaC5hSM0yyqOA4D
	 DdWOSlMeEQzXMoqUTA7nUtFG7oxrIbOoWTWhqh1Cop3r5+A6EfuJKmOxm858Up2QBFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0EVk9EV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34199606B7F7;
	Wed,  2 Dec 2026 02:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0EVk9EV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFED11F0278E;
	Wed,  2 Dec 2026 02:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796179214;
	bh=3tE2XkEP8NxlSCzHWZKWgYZplBXVOKMOUVMxMMmqJUI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=N0EVk9EVXETv/x1tr0gNTpAs110QkekOGKYA0hZJp6wCFaj+vjP9fJaDjAvDHruw9
	 rpQ09UL8u6ikKRrkAZG4wa+Bq71G/YnfLS4P/8APj5sndFp4SoSBjuWhi7Y49p8flc
	 vVaNB5CwTPn97FYcpTk0pMFyq+r57TMcCFW5hRWBEH63f4S8IdxPPxWplawIq3nxHO
	 mtvse5JuADrEfVa2EDPrqmGLsdxgF2CuDpE9Yzv4ZKhzJntJNyFSoa7uPr9DtKKAqd
	 UQpLdbRav+LODqmicqhkJOcWRF3Wje6lZ1VD5r1us05OUzGHZKtczhqK7IVFEd8l4B
	 TZFZs8wNonE8g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE74B380821E;
	Wed,  2 Dec 2026 02:40:14 +0000 (UTC)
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
Subject: Re: [PATCH net v3] xsk: keep the charged page count when pinning a
 umem
 fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179617921324.1132066.12552392193881900827.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 02:40:13 +0000
References: <179562059260.3381969.13546710565371160648@gmail.com>
In-Reply-To: <179562059260.3381969.13546710565371160648@gmail.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 bjorn@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 netdev@vger.kernel.org, bpf@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 11:07:42 +0900 you wrote:
> xdp_umem_reg() charges umem->npgs pages to the user's locked_vm before
> it pins the umem. When pin_user_pages() pins fewer pages than asked,
> xdp_umem_pin_pages() overwrites umem->npgs with the pinned count so that
> xdp_umem_unpin_pages() releases only those, and xdp_umem_unaccount_pages()
> then gives back only that many. The rest of the charge is never returned.
> 
> A short pin happens when the tail of the umem area is not mapped. With
> RLIMIT_MEMLOCK at 16 pages, three registrations of an 8-page area whose
> last 4 pages are unmapped leave the user able to register only 4 pages,
> for as long as the user has a process running.
> 
> [...]

Here is the summary with links:
  - [net,v3] xsk: keep the charged page count when pinning a umem fails
    https://git.kernel.org/netdev/net/c/1bff9e356e99

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


