Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628730;
	b=2vvtcVVCOORQItU404HM9ct/Ttd2vfrZyQWCHZSowmzSOH8/23W51P1t7H2FWqavrGqn
	 OrRmr04M0BC30Kpz/PrhSA0LfcdK6d2dO5RAMKEWhP21q3cCzLW6DGTSe1VMY9YF3gscc
	 vxByLMd2CsZRRyhPbwSW58ctIGXF2aGfUVru3F8AOS+puT9X63eY2pxoEbrdge8du2C0a
	 Wqpwza3aMZFQocUu/NRnmW5gG9WBCtSIjoOohMKL1tkGD7J4IuA36H7ddXvk+IHiS/2wz
	 itoUUUY/1yyuNZd63BBT9TxwScQVESk6xgqEsmS5fjj7ceZFPgmEZ2Z6OVeg21ckjag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628730;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OmSJCAet/eXynh0h+/LQqiBaiJAMTHZhv+XgnRhItbQ=;
	b=jlqx31QXV9isN8XLagv6VRf06Vw9MgRkYSd/UmDpm9yzzw07XI1RjHJcEWwKcb+OyWzR
	 TnGFVdQLtUtwayxJREiJq/DKGhLyg7pUh99I0201NxspQdbcNd2csgvSBLDh3vCHVkA1o
	 UqjHuB7lHRjgGyrXSE9SPp9npEk1qRJxbxSK5lCHq4FF7ch0YM5kgAy1/KNW9+3Vvm9AH
	 kuR09c/bBKazK9aPM8Q+bf6pKFedqIo5PFcX1Gu26G/2PvmMeX86CQOKXjVAGc82+tq3r
	 oHCePyk4e+yHbyEj/e40EWokzKerDk/jlPEcU/eXia0/rdV+kxVRQNRPeAjFPlhbcJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I0utQk6G;
	arc=none smtp.remote-ip=91.218.175.16
Received: from mta0.migadu.com (out-16.mta0.migadu.com [91.218.175.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C02606A32F
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 21:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C02606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I0utQk6G
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RuXOhy74iXzrYueZLLa/rpOAFweHOmWLsw+BG3NUPVA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797628727; v=1; x=1798233527;
 b=I0utQk6G3LES/eY0OXGf666EIAKY7/NbLztN4Wk+1rTsgUYkMts7WWYLf2JfxQU3SuQDCIlJ
 Lm0+W/fnu5YFsoLmsr88GgCcND37IuFflPe2nbqvS2CKTO1EBYw82Yu0PfaBCtaDRdVakEqdsmH
 qMcMHDOpqaukTOsPteixmh84=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7cad82c95d817f8e;
	Fri, 18 Dec 2026 21:18:46 +0000
X-Mizu-Trace-ID: 7cad82c95d817f8e
X-Migadu-Flow: FLOW_OUT
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
To: peterz@infradead.org,
	mingo@redhat.com,
	oleg@redhat.com,
	mhiramat@kernel.org,
	tglx@kernel.org,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org
Cc: hpa@zytor.com,
	jolsa@kernel.org,
	ast@kernel.org,
	alexei.starovoitov@gmail.com,
	andrii@kernel.org,
	gourry@gourry.net,
	ljs@kernel.org,
	martin.kelly@crowdstrike.com,
	andrey.grodzovsky@crowdstrike.com,
	linux-open-source@crowdstrike.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH 0/2] uprobes/x86: Fix failed unoptimization of nop10 probes
Date: Fri, 18 Dec 2026 13:18:29 -0800
Message-ID: <20261218211831.137350-1-jp.kobryn@linux.dev>
X-Mailer: git-send-email 2.56.1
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

These two x86 fixes were patches 1 and 2 of "uprobes: Don't stall fork()
when mmap_lock is busy" [0]. They don't depend on the rest of that series,
so they are sent separately. The remainder of that series will follow
independently as v3.

Patch 1 fixes an optimized probe that is left in a state nothing
recognizes when unoptimization fails half-way. Patch 2 removes two WARNs
that userspace can trigger.

Changes since v2 of that series:
- Dropped the references to the fork() patch from both changelogs.
- Rebased onto tip/master, no code changes.

[0] https://lore.kernel.org/all/20261216034126.786115-1-jp.kobryn@linux.dev/

Alexei Starovoitov (2):
  uprobes/x86: Finish an unoptimization which failed half-way
  uprobes/x86: Don't WARN if an optimized probe can't be written

 arch/x86/kernel/uprobes.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)


base-commit: bd13f4a8791713094633b4ac151c496113115ab6
-- 
2.56.1

