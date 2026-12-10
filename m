Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921607;
	b=DUbRyBsC/JwxBH4BQvXMtpKuN5J26tfqwiYpalhO8RGdg6+cpwqNd/uyiWwolPoKnBRX
	 H1iHYbEmedyjdtySeONLWihJQGZJNu4G756/G9eBlsUaGvMhsV2AfGg06GfKwSsf7Xukg
	 o70MtEEORGBftksJaDcyDbveFNNXiw8CFo65uCvpaYqXFkJtqMkSJc2c8rPDkLeupE3YE
	 LRb4/LnF0TIKVMiyylm4ssDBFh4qG1BgA/3WxzKFg8PTqCJ2LBsa6hd1lkA7sAGFhSj8E
	 kcxgxe7rZRalee5srS/3J19DdTCtRVaOUrf5cMenkJDk4L988zSNjIoGoZ6DBlOBi7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=2mRnMDYvSrrAsJJ//1Y+qujl+3hEWuQhqoi0TwdscsYtSIdfrP39XKs6xAnyqOzye1a+
	 chkxpsHuW0Ie9rZP99zfgYNvGYDAG2R3uA3HQZHKlUj0qdfEuZaIU4srV12rsGp+H2dOZ
	 JZCMFNN9MX9XHzOX6YKQMZ2600yo4n5zPUGqgK3LvLBPyGsWQnPwA72LjSmU6e3smahmh
	 w57phxhp1lDedYtjX/QwyAW0IZpmdaGHmBoJQejSryS2traOb71ulNFFwy4MqVAWai/BG
	 91xduuXKn9us+mgNPD+o1Vbpadg5UUVuxrlJXA9UAaoSKbRNlfuj5d7LdOBWvggnoaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=haNeQZS1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0842F606A327;
	Thu, 10 Dec 2026 16:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=haNeQZS1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCC441F00936;
	Thu, 10 Dec 2026 16:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921606;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=haNeQZS1ziROngCSMRnb4AL3MlekZQU4iYQLjSekurcBlSA4TuVsqwp0JXe63iSe8
	 Z+cfgjX7dbSuZ1GCR2GeuqBxKhyoNSS0o2upBlGVldss5HCJFggROj+rWYwVjPoH75
	 JONoMlRQAOHUFkgBrZPjiiU1xdRoUqKd4X2IlluXbAT2CP5jwaQ2J6N2bDHXsHVHpf
	 Cojj7JIFrFTDVZZ+MtcJ2OhoGy3nyXZ85qJ+Tn3hLOyud4E5K7Gk9hebPMn9GyEmEN
	 rwER4InCJkQzpOu1JPGgvAscqQmay8mbA9bUk5GpkgOBcNdC3EGxGjtpWKWd5LaCUt
	 n2Ve4aO7gim4Q==
From: netdev-bot+sinfo@kernel.org
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Ong Boon Leong <boon.leong.ong@intel.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Subject: Re: [PATCH net v2] net: stmmac: bound XDP and XSK TX buffers to the
 descriptor length limits
Date: Thu, 10 Dec 2026 16:53:25 +0000
Message-ID: <179692160539.3307.1262815028786530090@kernel.org>
In-Reply-To:
 <20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com>
References:
 <20261210-stmmac_xdp_tx_unmap_fix-v2-1-d0f3cd5d5ebe@oss.qualcomm.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
