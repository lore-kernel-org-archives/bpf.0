Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798354201;
	b=TVobTDHZTCZvmQEtHN0hz6ju9I5A06ktabmyEHQ35qjm29Tr9WhR+pDg3cAqx3SBL7NQ
	 J1q6bDXlFEJGb9xT+24kjkjj7MXwUXfw1ddQFBrb6erhmK8T5HrzSllzOP40DObCTNeXr
	 XbQC149kN07VhIWgjpYqNcqg8FFPtkrcYIQXhzeoTJ5nu6jzQLf0ScErWStyCAAEP/emA
	 sKILPpr74SFoCN2a9Fok6FucgHh+dSs1/X4a/ZCS3NFPH/ajKsv5sChaYr1LTmSLNfdLC
	 x2avtNCBefh2mBh3VheU83iEhgDcj+0kH1+4ONwhaTeue9jD/tg33hauIL4povhLz5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798354201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Q3xpwrtAbJaScMO06g255MInNjuVLr3mnm/dxWkUM4=;
	b=vtAv2Q9Zu9DiL1BlDZz6kaikpt73DschSsg/TWbQTmndUd2xhdCyuy4m0lizgsJ9JphY
	 uMowNXpLzhmqTLnV5dwkJqYDScAfbjXHozLZiCh7jDJOJk07d17ZZb+AxIQeS5MV03V7s
	 jpW+FHOh7hL6ZbbyUc9e6Ytr5ETrJRBFXY4vDIcw7mDQfsxQxEbXzmwrtbEIdm2kQ8b29
	 PVgETIw5QPYUMjF2kTegIvQT8ldhzz5d/CXIbuaVdDhMuxuDjRKTg0r3SfD3pPEI3bGE7
	 m/XL3cBEsKT7QMUJpk1/+F5cnXMfQuVFwxGZTpgEyxAXIEQK9uqH3v1uR3JCY16Gb/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeShaZrK;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550B5606A31A
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 06:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 550B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jeShaZrK
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d387cb0a3so930838eec.1
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 22:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798354200; x=1798959000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Q3xpwrtAbJaScMO06g255MInNjuVLr3mnm/dxWkUM4=;
        b=jeShaZrKU5IwlYtRplH//NWjT96kejNZDrSoPEbKIKNDwQi6zWfP8BNAA91WQ89Qf9
         6vTGqLTU7KKo9kyKGeubAqdSgoh7+XZFsU1w7ytL4x2L8MROhsYgetc2VRb/tW6KRWAx
         YqspIf2IlulioV+YMFGQ1eQjrOOBqHo4wABb1wQkMGPSHbAFixQh/Gk3R2cQspu4EDyL
         pnx8TyXt1BktsIBssrZMsuNMPAvcpfTsxVQf+ryaR59bRESARMDX/7FVeHoPXtK4EClE
         WyZU5OQLDQhpDz6fAKh8gM4SUkT88m8SUECzEQI2tLb0poFYCH8UxQA2r4jGRkuioaPG
         mY9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798354200; x=1798959000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Q3xpwrtAbJaScMO06g255MInNjuVLr3mnm/dxWkUM4=;
        b=O52LJ/2s9IMAde7xcDk/WyUn4FC7JoUV3/YOb2PbusZDer9IAkIUFZQooPBCYCO9LA
         sNoNPOwvquiw20LDWj0BrIZjSGtZP7fkWA+gGgCwv++s8LBn3J3+J7S6Y4/snrAvDZ1Z
         E+cbrCV5z5MQtavnpl18t4sshR2cMLBb9Zdx/NuGZ9bDV2sYrLjdx+rBQOiNdJM7OX5M
         VMEw168Wute0vsQvQ8EAXXaETjabDpeBL0/VjHwPjpuXLBG0eVSYDDItAiE7B43JC2vP
         HIC6xw22HDpor7e5HP92n8CPW8fwY7wtZOXWEdUnPfU3DYnDwK780yOfH5mPI2qYuxt9
         l/bw==
X-Forwarded-Encrypted: i=1; AL+hErHfdKGlk25lGc9diSmlMzw5o3dpexaEwMywUgeZWgR+F5BZbV6o9ciKMFcsscdhLbF9/dw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHqePNUkx+FefLZjPRvFA0mthuL3lYiAtukS9e6MD9lDrJipyK
	BnnL1/o+iZgirhinkXPE5BToJqo7FSCL70SSevIpAOz82EjugjnhCUC8
X-Gm-Gg: AZFdTZfWprtS3V7WVXNXDGESdv0S260FCVx/rtd1twc5S2Cey9/Lg3IJANvyJpP+SfQ
	FhbT4g5N8Ggfylp6TQXDUapc4vf3kU4jq0y9ofMDp9ItfPICdJXwZ5w7PqoiG5ICvsEXSDEJX9n
	02o6hwW8KI1fEbjwJCWZkdVI8enjBLm8WY99VfQdK2vv11o16WP2JoyWSU5ac57Ga2P6GW7MrPv
	uZwObCaMeQ0orh40B6NWELN/KTYxK3I2IArcEEjK4cXAOFnNRZFc7UJd97iFN9HWfkinrHzkkcg
	XCbsSb5G2eRZC/VDHuSSH7FigNcAEhNvtIwh8MwO+wptX3idg1MFkFjY/u7Dc7ErlJSPf7RUGnu
	LCdiiQX7bhkwzFRL6OsxF6+AYtu8lFIjJ4QlYIkUiCP1uqSWh7hsSPbz+ThirLYlzojb3vRVkGZ
	CuBSv7XAXHkuKlExjpirpqYUJODUHm4TVTK72wR0plPy+pPWVAL6clLZEEXUasBUq8/oJUualYP
	spNon1R32fsNWLMNMN77y1VoHNvaIOf4MiHe0dq43Q0F+Qph8XfIiy8BOAQnHMl55oXXIM8s2ZM
	U6DjJ+SheDfVEgVY1Z8J6i5ndkzMdnKGobhiPz96eEPvu68/m/yf
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr29432298eec.2.1798354200302;
        Sat, 26 Dec 2026 22:50:00 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm1083759eec.5.2026.12.26.22.49.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:49:59 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: "D. Wythe" <alibuda@linux.alibaba.com>
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Quentin Deslandes <qde@naccy.de>,
	netfilter-devel@vger.kernel.org,
	bpf@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: Re: [RFC nf-next v5 0/2] netfilter: bpf: support prog update
Date: Sun, 27 Dec 2026 06:49:52 +0000
Message-ID: <20261227064952.4088417-1-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e1c747a9-64b7-471b-8fb8-093b8f080490@linux.alibaba.com>
References: <1704175877-28298-1-git-send-email-alibuda@linux.alibaba.com> <70114fff-43bd-4e27-9abf-45345624042c@naccy.de> <ZcztLZPiz+FkF8kF@calendula> <e1c747a9-64b7-471b-8fb8-093b8f080490@linux.alibaba.com>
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

On 2/20/24 07:16, D. Wythe wrote:
> Glad to know that, I will send a formal version soon.

Hi,

I need BPF_LINK_UPDATE on netfilter links too, and found this series. I
could not find a later version, and nf-next still returns -EOPNOTSUPP.

Do you still plan to send it? If not, would you mind if I pick it up? I
have a version rebased on the current tree, with the same idea (priv
points to the link, cmpxchg/xchg on link->prog) and two changes I needed
while testing:

- nfnetlink_hook still takes priv as the bpf_prog, so "nft list hooks"
  oopses in nfnl_hook_dump_one() once a program is attached. It has to
  read the prog from the link.
- the type of the new prog is not checked, so a tc prog, for example, is
  accepted on the hook.

I would credit you with a Co-developed-by, or keep you as the author if
you prefer.

Thanks,
Abdul Wasey
