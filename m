Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014005;
	b=HrlU15wqqtWbwGSQI/BxC8sERwm2U3Q2IJ9CJKlQ3ReWv5ArLwf6sCacRcyYgFP0p2Vf
	 z2nDc9Y/WhJj18fJgONqCvZ3HXC/bkJ6AVV9GtXSsHuPkVv27lrlqt6/9RPVBhcZttkir
	 mJ+F5S066eUDhW25ZOWUCURuHGbc0thTPIoMrQnhx+Dkc6fhPwmf4F6+PKHCjoSVMeUY1
	 OguAQNQK7ZZaNNH15tLteNN498ONuzaVG8akf/V1JYkYBeO1AcBHoxW3BXY7/A7LiBmI1
	 ucatJq8F51Azgv2z6RN12/iWyr7F0BW04VUZ3h2VyBc0uYQlsCU2I/VqzPP+KqBpU6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=Amfd86eCvS5exCuvXgxwz6p43IxlzcPsL9B4ExgKwB8=;
	b=vJKNYNeCvm3N/n3g08NwJna8gEumAzQID/wnm9BB5gHeGvz3s3TKaUgYlr7SF3hxEuDb
	 zfHkT18vC9/0SNNNgwEeQXVJQzCV1se3BCuNbIDqah28lG9SE91BHnChvQ68exIKizmJh
	 jSnffqPCEAAWRgg7QKHH0VcYhD10VkMZ1i2FJjtFwZFJiUTOCO5PPEQROrDiSUr6biAII
	 w+6Zdj3y+hsG4PNzUk1Rn7dJLd5gRcjHYHLjWyo+WwlGRd6Rmzh8/QRxwsjwhBnxWWifs
	 ubInDfWBm4EPcEV1xbvy2OOoJCvceNOF39z69z15Ke/hRBdYvTnY07o5Ak4hNw7NXrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RzLa/ZC+";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FA0606A31C
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 04:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30FA0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RzLa/ZC+
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f052ae3c86so53766735ad.1
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 20:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014004; x=1796618804; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Amfd86eCvS5exCuvXgxwz6p43IxlzcPsL9B4ExgKwB8=;
        b=RzLa/ZC+EPeYzQrqkGOH2XVx+IVH1k24lVYNbykucTFdBHiYT5VlVPHj7rmWAfpA2e
         vJTWOJsc4eTPVoo1R0M5zmQbM8NGi4qMg8t90iK8wlV3y+5DJ4Y2E7qf8RcIC9VFvm/G
         Uy0DOupkGNpsqozfKsCWume1XQzlOT5lpn1isgd/XnfZy3nfACGHolqkeHovT/mGPzI2
         MjmZEDheYUIbbtXnjGI3N9RjNAftVjx7IqTRzGVEq9rFo/mq0z5ASnPiG70ccz75VqSi
         ka+MnZ7zuVWyogAcLexUbCmBVZyjN3PphWGKaeX4bgLe3WttQpi5PlJ0TlS0mGU+7kc9
         rvxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014004; x=1796618804;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Amfd86eCvS5exCuvXgxwz6p43IxlzcPsL9B4ExgKwB8=;
        b=Q7QCFlxKORKwnqbHuBjX3o5POYknnuKddzXx9DchBVIaF3StLmiV9xXBICt57WPCfs
         rTLSXHBkF+Oa7EQ0VHiJxxk1o6ohh7O/DDKwnGcS5mwdW3iu4JcBWBDuTwxLVl9tJW/T
         9TcVjEgx+tvWPgsb8QPDdDVexLSAev2uVBYQYo7aTmuZzTUsuKuhIYb0FxbvfMOI6cEn
         lDuDf4wwSz+qW1ItfFYwhmbyE+msqufG8eFw6Ugcm1Ik6ijXlHP9sXZyMepHglgxPs2v
         zDIfbmQZBEdTr2ARDWzk3mtI8Mdfoq4f3v6Zhd7bAhyUwn/8SmonvJUgSJtNhfV2/jtf
         Mi1A==
X-Forwarded-Encrypted: i=1; AL+hErHOJXVLueKumFEouipcJd2yPRYSdWhguDEMhV0vlMiA2W16zF5FyzLGhZyosYvEiA/VmTE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VFuZEgAG5dWwu5xnFsso91v6f7kh7cQxoCls/4Pj2jabgdHgJ
	XJukCkPHmWbJBtlqAmBUz/F+KYguRqb9a8YDZwbG8rODIrXzfDtOrw4z
X-Gm-Gg: AZFdTZeryXkOeXQdYO7x+cHePvHOBomSn1A/hHxI8FyDAmgehfFjh9nFu9ohmocDf1c
	c7dKbzud//OYS8LxJRf49d/gycrUFUOHYfmHW7wzc5Mw4CHUzJv641CD27shuL5x1QgQDhZFUXx
	y202HQF6O1m+dgmwvQzPQQ3lf+ibKSpN1bSlEKJJpmvC7ZMwr5qMtmWM8UgL2gXeqYJPUZ6pMD1
	Tt55jHgbjqoeigZ5GA1DZErRQ5CzBP7T4OQsBKnD3tPZOQyzRRmRo85rPLgOAM94oUECd7ErrTs
	/DG5xTubUtyndpjqNtrZf4TYvYF5jRWWI6Ji6eHnsZyfTTxDFwtU3V9uYc4UmlEJaze2VzwgeRP
	7TvEsjaU4ywEQyDyDE7vNB57OCeOS1P1nCyWZ9f9wr5EQMozsb87aGc4O63c3/PNFa649LbYwBB
	OxT33mgqBa6i8k1fznyw7Wvr1yPqMdc7bdNOB27VY3JHmKWDpvgrjiSmPcbprZQid5XKIQj3kGA
	9B3/2ql304TzC7IfYK5fFj6qHe2Tt+MyBNnsvkqdabODJhyY9djAnAdfeg+qGU9SrnH6akhkChz
	QQ2jHfBqqhzVYZePt2o20RaDWKiqkAuzgs07VcyvfcGUTNsSnE6xm2sm7Eu5kuIjnhC77EKq/Nu
	4858N/JtDPwcb11Ag86oLnVSCA+9M2FfW+g==
X-Received: by 2002:a17:902:eccf:b0:2f0:25ea:8fa8 with SMTP id d9443c01a7336-2f03f176abamr349185865ad.19.1796014004502;
        Sun, 29 Nov 2026 20:46:44 -0800 (PST)
Received: from localhost ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f051a566f7sm146977335ad.41.2026.11.29.20.46.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 20:46:44 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 04:46:43 +0000
Message-Id: <DN89TUXF6C1V.FZU2K8K2AQH2@gmail.com>
Cc: <andrii@kernel.org>, <eddyz87@gmail.com>, <memxor@gmail.com>
Subject: Re: [PATCH bpf-next v2] bpf: Free graph roots without taking the
 object lock
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Quan Sun" <m202672221@hust.edu.cn>, <bpf@vger.kernel.org>,
 <ast@kernel.org>, <daniel@iogearbox.net>
X-Mailer: aerc 0.20.1-355-gf870624f6c37
References: <b887fe56f02f8578e41cf0009da7638fb6f8ec0c.1795627805.git.m202672221@hust.edu.cn> <20261130030105.27875-1-m202672221@hust.edu.cn>
In-Reply-To: <20261130030105.27875-1-m202672221@hust.edu.cn>

On Mon Nov 30, 2026 at 3:01 AM UTC, Quan Sun wrote:
> The kernel and BPF selftests have not
> been built or run for this revision.

wait what?

pw-bot: cr

