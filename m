Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442093;
	b=gCkGC5k9WV2hsZtB9H5WiPnLRzCTONOMQeXVLypNP3vbv5RsfcZ3E2N9u9ApQ1G6jqCH
	 5dD9tDWSJblJLwOS7c0rOX9z5dvKUGmybzzqh0IkeanuJZZLkyH32nDrJLS3SPD3l/uyJ
	 Mk3/KQYmyUiQj37ATo+oXZiPlYiaou8lrImosjsJs1jBEVZXVFQ4bQ6S54VToRyMHZMSu
	 HqFHo6TE7rhN90JrR4ClhuS/1O7Lknvns2mSi73fMNzgcGU/QgfCqAjMq87G0xz+KKR4o
	 Np/Nk1kM7GS7ZAUH2bd7V6ypMGIIjF8OuqYwxSA275jXjnXx0uC5QktOUh2DlZwhKqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442093;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=D0hCRbGpsvSWiEeaECm9I0Wo+gVquR76Rqmuk+G9Mv0=;
	b=vKrdr+qlEGBgquCXZgJaaFxjx7M/MTVbMcmA1Aw6FVsMHgKDF9QMGbpBLVDQXG849vWQ
	 RLDQikpIT4QsSHgjyMSa3ZXSaWteoRP8qtMKdHfP5AaWPt6ps+1huA+/VrkVhe7Ua/SYi
	 wD2A3qcStOXSYPywymZiYBbk5nicNN2FwZtAErxx0dJz3UbPHRIBHPADf1Tl4SEE4jXPf
	 l+gdYukv6gDG5g4f9dbzHRyEKkO88XHZulM0ltaJJbrFlwNBc5lcEUT24YePILLWyubSf
	 UjmAjVYnaIWZ79RI/NKN4j8xp+yGDx4iJJLG0crM6f8C/sRB2ICYTpfp/r6sSU637cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNsybG2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B27606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 17:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNsybG2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8771F00936;
	Wed, 16 Dec 2026 17:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797442093;
	bh=D0hCRbGpsvSWiEeaECm9I0Wo+gVquR76Rqmuk+G9Mv0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=eNsybG2KJxUK65r8zWfby1V1dkEQdeFYskW43Pjh7sb9tKSIVnDwG//qMNw0pQJ47
	 39xV9VcSdU8EwST033HGm/35Dl21JhmPjMJsLBRjwHoMON7yZZ/k6odZCDmwuB4wuA
	 8y/GTIawebxxtwB9YyPfc97MPyh9TVEB5BcqWGiYp4naJprA/eU9y8Kuu4LtSqR4kt
	 vCH01mFePPMRe3P8cOGGZaxRy+nyv0smR4apN6/m44a8T+7Cvf3E2jg0qoDPsJeabU
	 riqcFtQa//qevsJ4IxgLlHjJLkXFHJiFQDwbR0tQR2A5mjEFmNe4LM2BTH3uRSIJGm
	 gS9WZpLysV/mA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1F1593808236;
	Wed, 16 Dec 2026 17:28:13 +0000 (UTC)
Subject: Re: [GIT PULL] BPF fix for 7.4-rc7+
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261216165440.1769545-1-alexei.starovoitov@gmail.com>
References: <20261216165440.1769545-1-alexei.starovoitov@gmail.com>
X-PR-Tracked-List-Id: <bpf.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261216165440.1769545-1-alexei.starovoitov@gmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf.git tags/bpf-fixes
X-PR-Tracked-Commit-Id: cbea40d5e08a7bd64f5527af71782f965f4f40b2
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: db76e4b3b62c3466ba829ce49da26324be6ae1f2
Message-Id: <179744209172.1809233.13867396230526540654.pr-tracker-bot@kernel.org>
Date: Wed, 16 Dec 2026 17:28:11 +0000
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: torvalds@linux-foundation.org, bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 16 Dec 2026 16:54:40 +0000:

> https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf.git tags/bpf-fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/db76e4b3b62c3466ba829ce49da26324be6ae1f2

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
