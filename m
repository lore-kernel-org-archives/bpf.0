Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309607;
	b=2kvFDz0I5Pt73dYdiWzAAGkpkqG8pBDkbWn9vj0m3ih7Hsgt3f4HZVFZ7g9XEPnhjHxi
	 QsImgAwdEWhDkNILnD4g25FUicuhD/3+uk2Nc+u2csZKfggf5voKjslvDAKBK99jJ52Yc
	 EIq2okrL0VKoa+mPMlkFhu1m8kF+gRspgIi7kvsud+NHaTXsp5IVtfyziGXlJcFJvGJts
	 nmuE9+5IsCpM8ZzENMQKII7fwC8VFyolrcki2j9xDmeqs/XhW+olmsMR/NGrQw0pitVj4
	 y0PpOM5CK8DyjJvWf5PSMQmor6cGU/RTpbc++BPYQy8zxY79z/jxJbbzBp4vL+u4H0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=3PZFZwt+m3mvTnJcfZBe1MhvsQnzZ9g/wYFc7pEyZEw=;
	b=5t+8V6elP6k/epDCHoQvLqks9OT8K+EHM7Cv6vvJt44qUZio4v5jYRQMHhvpNDPJ1hI0
	 lJH7zNHR3hW/PwMwo+bpV6E098p5cfkGXfQdKDELvPmtXF3nk8WAfgqCIoDBQvJ3OnIek
	 RrU7sPllzppQO8Ol9BfiTuCDCq2Lv4leqkHzTk5Wezdu7MK6LhY0SIQEvGgSdT/Fvm+Sq
	 tHFPvithWUz7fanrHV55g/u1+BS3ZWY7kSh/dhFsfReIUGA49OBDVWSyb3rPPaqMd0uRD
	 hWKwhYlF+/AGClhSwnjO8mldEV0rWrIHSCXUecNEhGYhDWbQy7IwhNSI1uvvNqXagxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3gXpB1O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC69606A31D;
	Tue, 15 Dec 2026 04:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3gXpB1O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26241F01565;
	Tue, 15 Dec 2026 04:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309606;
	bh=3PZFZwt+m3mvTnJcfZBe1MhvsQnzZ9g/wYFc7pEyZEw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=m3gXpB1OMuXdNAr3BxjM9HP1PGtqoH/fw7hpmHaOtnx+cH3iQ6PgkzStA6DhmDYyZ
	 LGdKY9prakhE5UzxlH6qmi7iRhfDMEADqDTnnVOOyXezDKHO+X9DZckOgZkisol+gE
	 uE/qB9suOlOe8F9O03n2uHOFVM6m37rynXRXJs3eY1yPxevf44BHWR96n9C6jSdR6p
	 1a//a43bV9Z2SBXBHS2EkP/S4wdwLX4O4DxQeNDo7bAbS3bsz0QimhfumG0fv9YzgZ
	 LTw1EoDUenES3UgrVWrhedIBAF6qDPIu/l/QrBydTwQHyLu7cwpAHrzxhA92h2h81Z
	 CjQElVkiRE0qA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B3F3805CF3;
	Tue, 15 Dec 2026 04:40:06 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] tcp: fix CA state on open
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730960540.3860734.8416963800692765373.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 04:40:05 +0000
References: <cover.1796812457.git.p@1g4.org>
In-Reply-To: <cover.1796812457.git.p@1g4.org>
To: Paul Moses <p@1g4.org>
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, fw@strlen.de, daniel@iogearbox.net,
 bpf@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 06:28:03 +0000 you wrote:
> Patches 1 and 2 fix the cases Alexei reported [1]: stale CA state
> when a route changes the algorithm or a child inherits the listener's
> private state.
> 
> bpf v2..net: Split out the two TCP fixes. Patch 1 is unchanged.
> Patch 2 uses the existing clear in tcp_assign_congestion_control()
> when the child takes the default CA. Drop the prerequisite note.
> v2: https://lore.kernel.org/netdev/cover.1796374535.git.p@1g4.org/
> 
> [...]

Here is the summary with links:
  - [net,1/2] tcp: reset congestion-control state when the route selects a new CA
    https://git.kernel.org/netdev/net/c/3935b9d12fdc
  - [net,2/2] tcp: clear inherited congestion-control state for a cloned child
    https://git.kernel.org/netdev/net/c/fb4241541b31

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


