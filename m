Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524630;
	b=R5eteMOzWucWwDkRvaVsU3ofGAthwxBy9lM2fuyPxWSDtSk0AQAO6Nq/JzBqGT3QMrr9
	 eZA+avmgYQGf4cdG3gKcidp3QneKgKn84mkdv1AaNLCAv5V2R038Hz35ggPWqUlVOQkcG
	 XkHlV3S4EDcdakn9EdFDBLmZIdBjwL99RYG/kra+k35dr1DwyGnXCvUw+9QJAYkxYcYWz
	 KAuptTh0a+dHGihOM1dQeaMDaq7DTCoAiomNTqfhVrJ7H8jzsI01PwT+cmq1wAw4suEPj
	 KsFyGwYW2yOwykbMLZxGIFw+jN1uIoOMQEw5BkguZG6LPAANNBRaOQ0ZIR47RTyCmpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524630;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=P4q2g7qiRnTCWpDAsbFu9HHGzcssGbIbRW0kCvEz6qM=;
	b=pC9/Npfsl4ZbXADi6B+RFQLRrvAF9+YYyccKknpfO2f6NLSKyeZs1A+xXz6hInK8PA3N
	 3/MFdVy7yTC8L/b4FcTiLp+8+FZz4hQZDloCF5zlmogDQnvGnbylY2A5sxOpM2SZSgJDe
	 AXwNmn8kkob3D3n85n9VzQ2aCCFxyOPuH+XNUknDpMPnzOp2AcSTSt4515hunMVqt/oGY
	 vHR79tb/kZrXgw25YND97RJ4GHISOSkXDOKPxBI7jgtF5HWmI177tQf0bNiR7LycJGD7U
	 HXIbY2vtJWh++lY++1oZRNkUViP/ywQ6w2Jow7lolBZZKU3Tx6CbpjOH2y/Tg2YAblQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2A8fSXS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B8F606A31F
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 02:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2A8fSXS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACC141F0093B;
	Sun,  6 Dec 2026 02:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796524630;
	bh=P4q2g7qiRnTCWpDAsbFu9HHGzcssGbIbRW0kCvEz6qM=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=b2A8fSXSVqf8xhz1aqgTxSWUe9JtC2B3JkglD6M2+jphydsSrr/PFqCUegQa3dxuH
	 PXxmI+2SIgixAok/DoAPEPsGCXGYprJxUYXf/hirYdTJnF4u4l1sh9of1mEqLLVYCK
	 TY8pJJOL9ve4dOFOrQb4sNE7vGU+dixmOruEJQI5VFy6bQ7b6N++gVSeodu2nLUEee
	 +kmlEUm6yVkXIwvEcp8+exh93EV02BbjfKElRyKDCrO1iI+PoCWRhOVsFSg+r1mWIR
	 0mq9QoLek7SkjMxpB4almMT6chZrukxwYjcXf2h9zh5UKfhKmlPXLt+cBVgKxKDuS7
	 t+FtaKbhzW3xQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 993583808236;
	Sun,  6 Dec 2026 02:37:10 +0000 (UTC)
Subject: Re: [GIT PULL] BPF fixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261206013621.3015100-1-alexei.starovoitov@gmail.com>
References: <20261206013621.3015100-1-alexei.starovoitov@gmail.com>
X-PR-Tracked-List-Id: <bpf.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261206013621.3015100-1-alexei.starovoitov@gmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf.git tags/bpf-fixes
X-PR-Tracked-Commit-Id: 3f3cec96f838bb02b3b831cfa9cbf112c2b23741
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f675d60c148fd68d967d27270c79c75ad665d9c1
Message-Id: <179652462909.2447158.14183230950546051415.pr-tracker-bot@kernel.org>
Date: Sun, 06 Dec 2026 02:37:09 +0000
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

The pull request you sent on Sun,  6 Dec 2026 01:36:21 +0000:

> https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf.git tags/bpf-fixes

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f675d60c148fd68d967d27270c79c75ad665d9c1

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
