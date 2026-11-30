Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050412;
	b=EUufjuA1Dh6hqmqgWG05iWYbI/W5uVDohI8jjqlFX5I5k1/fMkLaV7elcH4QJotmFSOG
	 Dxj4hKdU+Epl+So2nkuASR/F6Y5kHl7+NGDExDYSL11R8lj37r+242436eN91aUAK00k1
	 dskjIoStgr6ZgrSDsCwd6/+5KHHPDXBI3orB3R7+AYgIPatOvkkwLFCYzfH/nBUC8lRC8
	 ubvffboBqj72KAdZCnqOAXMDp/m0YHc2Gqomz1mzvAxFFcvbvLQMfNsSyRSmsKOFJ5ScN
	 agkWP376eiXSb6d1Y2ywwK8LEpNXPyr5J27udyeoThzIH+JZEEIEWIzzzB2TE5LGn1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050412;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=0YoEEXHfsLHvChBmxuEGwe69DN5TcvY4eTUqP1zrXHM=;
	b=bxYP+lNX8IiD403UKk6jRxXizp2tyaK96EyHOD68bNu/922vvLj8gdARPQv2MjJRLGsh
	 BkrlVBtSd9yQNx+WO4ikJbhSKEb/aWG2k78+Piywrrofv/ZxfYVglWJLrxSgWsNDY9eY8
	 1moF7SiWNRDCJVBV+19ZsN16TXR0G5cIyBJVT4jCk5PWnMUG3DHWZDycWS3AY3Id9VU6J
	 cqO1ixA/xjK/618VHLZApFuBa7KnowOaamn7saS0SESTKLgcZyGEJJ0gB5GCCGhxuQEEb
	 8i2cByb5PUXH9q7lHmdKcJanz6DMGbyE/G7s3T8Mm4D+hl887D4lLJOot0zT9m89k0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cyber.gouv.fr;
	spf=pass smtp.mailfrom=oss.cyber.gouv.fr;
	dkim=pass header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=lNZHdqu6;
	arc=none smtp.remote-ip=51.159.188.251
Received: from oss.cyber.gouv.fr (oss.cyber.gouv.fr [51.159.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC4F606A33B;
	Mon, 30 Nov 2026 14:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CC4F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=lNZHdqu6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=oss.cyber.gouv.fr; s=default; h=Message-Id:Date:References:In-Reply-To:Cc:
	To:From:Subject:Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:
	Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID;
	bh=0YoEEXHfsLHvChBmxuEGwe69DN5TcvY4eTUqP1zrXHM=; b=lNZHdqu69vI9evGp5meb0eG3mB
	hnZkoWbhshk4uYZSviifncv7syTqLB1rj9QLNiTiRTCRoVaXHUJ8LDuh4Z/bhIHvbt2uKa+chUwKE
	GeNJPbfcrZYtV4ag4s6C46c6L4LOrb6U6oYFerG0RUa1drHUdAzRbg1HZ9QOBNptzEZCI3rbcLBmt
	J1/eSBMdiy5MFnhCUfvjFJp1YotbVtMJxsMoHhx/lxdwJ6JMG1NjkYuMdJvoKRO1F0atf6nOzyrOu
	gGEpNs20GNXvtxb+I37yiCiNfIuUfFsKSyrDx6fL5O9g2bfjUwjZQwrFMMbFKs8haINIYFoF6GL6/
	7wrUjV9Q==;
Received: from laubervilliers-658-1-215-187.w90-63.abo.wanadoo.fr ([90.63.246.187]:16800 helo=archlinux.local)
	by pf-012.whm.fr-par.scw.cloud with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <nicolas.bouchinet@oss.cyber.gouv.fr>)
	id 1xY2ku-0000000FHdz-3g2Y;
	Mon, 30 Nov 2026 15:53:24 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 6/8] lockdown: bound the status string with
 scnprintf
From: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
To: Cai Xinchen <caixinchen1@huawei.com>
Cc: nicolas.bouchinet@oss.cyber.gouv.fr, xiujianfeng@huawei.com, 
 paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com, shuah@kernel.org, 
 kalevi@kolttonen.fi, maguicai@kylinos.cn, 
 linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, lujialin4@huawei.com
In-Reply-To: <20261130082914.129495-7-caixinchen1@huawei.com>
References: <20261130082914.129495-1-caixinchen1@huawei.com>
 <20261130082914.129495-7-caixinchen1@huawei.com>
Date: Mon, 30 Nov 2026 15:53:11 +0100
Message-Id: <179605039106.14142.2551196304504378729.b4-review@b4>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1027;
 i=nicolas.bouchinet@oss.cyber.gouv.fr; h=from:subject:message-id;
 bh=LL9Vx25+zYg8XX179UI2TPhYbtOux3c58Mngx8qWF38=;
 b=owGbwMvMwCU2peIRu9mVXWKMp9WSGLJ5e+85mSn6K7rN6BIufXh9hcaR3vCSSWd44xo/PatIn
 vvky8bmjlIWBjEuBlkxRZZNbuf6ZucqP3L53XYQZg4rE8gQBi5OAZjIlteMDK9eMwa0dS3y3bL5
 7lzu/StaY64HpT3l2nvSWP/w7LPfGtwY/goUX/v5Yy3ftZ2nt390nZCZoatYGv/71HHfw6pSe0O
 M85gA
X-Developer-Key: i=nicolas.bouchinet@oss.cyber.gouv.fr; a=openpgp;
 fpr=FB48DC6D172A3DE30BA94B0DA548BF06BE454ED7
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - pf-012.whm.fr-par.scw.cloud
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - oss.cyber.gouv.fr
X-Get-Message-Sender-Via: pf-012.whm.fr-par.scw.cloud: authenticated_id: nicolas.bouchinet@oss.cyber.gouv.fr
X-Authenticated-Sender: pf-012.whm.fr-par.scw.cloud: nicolas.bouchinet@oss.cyber.gouv.fr
X-Source: 
X-Source-Args: 
X-Source-Dir: 

On Mon, 30 Nov 2026 16:29:12 +0800, Cai Xinchen <caixinchen1@huawei.com> wrote:
> Use scnprintf() instead of sprintf() when composing the lockdown status
> string in lockdown_read().  The current set of levels fits well within the
> status buffer, but sprintf() provides no protection if more or longer
> labels are added later.  scnprintf() makes the buffer bounds explicit.
> 
> Store the level label strings in named arrays and point the matching
> lockdown_reasons[] entries at them.  Their sizes are compile-time
> constants, so the status buffer itself can be sized for the string it
> holds: all three level labels with their trailing spaces, the
> brackets around the active one, and the terminating NUL.  Whichever
> level is active, the string has the same length.  The label sizeof()
> values include their own NULs, so only three more bytes are needed.
> 
> [...]

Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>

-- 
Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
