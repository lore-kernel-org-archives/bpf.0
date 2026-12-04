Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366813;
	b=op0C95ZdrGgJdlSYwjHEMMf1VC8+bRPshLa+Advl9Cfw43tyRivQuBvD8pvtgIR4QT5/
	 Sduo4Aqzzddyc1dVcd84tFsJQHoFWr9AyDTud6gyS2ms6vvggEhG1zSWE/qY5s3Ywm2CP
	 d3VKIs09eejnbvXVdjL1pRZ5VEtBBVpmilcWXry82MOXpbotXHs+amowt4Jg8gzwy5Qgl
	 Th8IkW+67FDMdhuQ9Rt4z3I424DBUUZvxcjU6CEs0FlxoDhPic0C4SYCmyGrOuusUmxpE
	 8iRM+bo/GcB050IqgLqALJ/mZ3lFgPzFqZZYX0xVMSAj/49c57EcKATSZ1TQMa7D5Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366813;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=NxuMnG/uoFAX5WFUJw/2E2gtslS7GYInPqsN1prCk0edl+tBEuSg2FlXfVEajsT3Pu6i
	 N47rbpoC/uz4yP0wnKmr8M7Yz6dnMudEcx7H+NcDFn/ubRqmbaZWr/p39VcIQAk637AQ+
	 991008YAEtuVGOtC4wM2UT2N2d/tQHWDAmykNe/e5Gvryul/i/4z/kx7j9Nk4JvJvb0ty
	 XRgQTG0aioDsOmqvfYajKX0b79KU6mCzLy07FggVRxicHHIR1Au2DTHbsEH+bHKggl3gB
	 4e4IiBZFXBmlxJ6UzyRSNnGNbuL+0ypiQPFFyE4UQdmQ4JpKYPNpasfGWCbkgIZVPXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ePfeK/c1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8956B606A322;
	Fri,  4 Dec 2026 06:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ePfeK/c1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4241F1F000CE;
	Fri,  4 Dec 2026 06:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366813;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ePfeK/c1EmtVqBDTQp3WAU3ykOhjgx4SE4PvfbaTHeezNLLP+aPjF44nNHXThQ7QK
	 a0fvMIsakve/HhMAvrYoYxvV9NpiZE6Okm/Mqtz8iXyjHPwpO1NM0HIDpu12rn9Zd0
	 s/zKTSvNfTwbHpvblxBMWZO2jwEN3gV2NfrT1H4Luc2pqIpffOlA3Sj+niHb7U/XYy
	 jjuLyIyCqG2lHtzyw5Uw7fc9cfxX3dE1fKsZiPTRFsdHLRNrrdx3aCK5hfwFPaJZiA
	 5cZ+2sB/aGQ2d9N6Y0/eUgL3C4z1I05krksvUpe1p2ETLQPdcBl1aoZFZHeRWNu4ZX
	 kZZNp/GEODQ1g==
From: netdev-bot+sinfo@kernel.org
To: Paul Moses <p@1g4.org>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, edumazet@kernel.org,
 ncardwell@google.com, kuniyu@google.com, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 martin.lau@kernel.org, kuifeng@meta.com, Alexei Starovoitov <ast@kernel.org>,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH net v2] tcp: Skip congestion control updates for the same instance
Date: Fri, 04 Dec 2026 06:46:51 +0000
Message-ID: <179636681177.3305.6291918735910856287@kernel.org>
In-Reply-To: <20261204064347.1236840-1-p@1g4.org>
References: <20261204064347.1236840-1-p@1g4.org>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
