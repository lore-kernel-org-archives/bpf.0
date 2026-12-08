Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765388;
	b=uovB11EN4Ia8fkG79e2gvxZTMskuW029IX/bHy2kKtDHASn/DVHjoR2UPOdFdlmONLOc
	 Ed63lVwDg50IFwm7LgxHc2hiaUm3yRYdtyD/SIgpDl7vtBsDqGeM8w7yXq65edM2dy/O3
	 pS4mmobKoMZSCSOOdOkZxkJh1zHTSDsnwoJ80Qc34yG4Pvay6Yfug7yP4DCGiteN30Qbq
	 BCGCAB0ErN3folTcu5RICaA4TmsO+c/lLYT+CZKbYQrWpx3LfqQg3X0PAr7q8rkkp/nWl
	 T8CkvieAMJwh23m8eFFAxS3Ieq42nwO0JyfFCG7bX9tCvEvlfqYlVPQm2jykkDut5Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765388;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=k7gezRBPwr3AUiBor2fUoAaDWG54VX2S5l7JD9/n6I4=;
	b=SH4Y4GsUqRATBQMwJXg1E563An8V33tE/06C6nLuONNn/zeVaK671N2P8liZUSl/E7ez
	 wNjtcXVzJ9CU+RKvb/2nHBrK5nWjZQNdKI0V2OyCE1WL9vCBRIITTHH9hoESzzGRUxdml
	 Qyy8CiDo9pRyiguINyaVNLWNPvYqkNdoAHL4UKNPmP/ftpknboJ+bhxgfcNsYnQr3OVrs
	 oVk/dT3n+x2/HdDcptg3r4z0UQoWDWGffENSKqSmDcuNErH+KBI+Mb17mu/ukPD6X0FWZ
	 T3zfPGBJDayZFXVi2fudZeOYG1/pxx7nXGqPcV3pRvULl6OpSbL/0aokP4NuLKWKNlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mx+SIXGg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6F3606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 21:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mx+SIXGg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32201F00A04;
	Tue,  8 Dec 2026 21:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765388;
	bh=k7gezRBPwr3AUiBor2fUoAaDWG54VX2S5l7JD9/n6I4=;
	h=Date:From:To:Cc:Subject;
	b=mx+SIXGgymq1Hld09F3mTTGwmy/lxuIiMWE/rpvrog0DmGF3EcfSWHpCvEqnczTHS
	 /3+bpp74HuvwWBdJUr8sKsBiqMMNhDdhyYCycpdc76Cu66FNjkf6bhdr80SZHNXXZ2
	 aRuQUBfGTYtQoN3ttoBt/ruvzOWxj0a/5LclpHUVuQy5iecHIiDIIj03ai7INxEq58
	 fR9jWjZByrr0UK2JMiWT4UuJblANxpqTl7Gkr6t3yKUdx3eAGFDHDIcQRn5oFBWQnO
	 KS6BXth4MNY/N93YzoDiAsZBuvYv1pFB0W8jQ1YLYMuZOLeN56YA1EBav19YHVdvaI
	 qvSNW3TZPRz8A==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 58EDB780043;
	Tue,  8 Dec 2026 16:29:47 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:29:47 -0500
X-ME-Sender: <xms:y3YYa9nW5n3MT36aE52XsiGgFTJO6M94ygs2EUhl6gN24MNbME5tqA>
    <xme:y3YYazpE6xlfyI9HMPFrtbMLfFJqWlG7mQqJo6tCzhKS88VQ9-nQ2B0bKpGFu8MvL
    umyK6qkzyuJDtC5-H-Rt-exIOIlolt7pi4Kt0GNyTDXFsrmH60cSKIq>
X-ME-Proxy-Cause: dmFkZTF41o3QzgndFsXwNIFb0bOy9Bi1oQTE/Gjj5Vy00Z37zuJK4IPSAwebJXvqkLz6k9
    sccbBUXV4dzcMoP2qhma+gh6FSgM6JOKg584B9KVlSzKCQYbvjv83Cjg7w/z8Sf1sxTicp
    JoH74iXHL4ywpZ18/5TWC4x1BbAd9qFGDTvGFeBjmn0NuVEkBpvUcIxg7qhbK0e6g6Vueb
    l5isQR6BDrA1W5iu4JQFJu46p+2KoTA5YqVUcpjiER/J1NkhDBMhVGps937+djiJOIEPxK
    IlX8XraJKkLoXx5figAqdisDAnuLuiAcD+eWenLrzNACxT0UPhoU/gQResw/xaQyUqSkkZ
    MVWbwSSzRBJZyknsG/9mHz6Cc4b7djmuc7FqHd37Di9g2iTYACxq3nPNgwxZ8gNkFAqjCO
    Cqhn5TyH7cM7fL/j/1LuQ1rQrwmyDiEMAHTqWJasJk0zFy+3dog4+1ME9KA0eUqlUF7Rc/
    8b4F+l9kxwIp/5CBpRW5op3/zEebYUK2vdUZCdXZcR86gNA+0KIfOHcS1ciZOiQ2kOPfYx
    D2JpGb1u0/Yd7xHRuQeljmgmFMisMXerP1kjdadaL4GwHCvBpH78AcSxsvvSjDP2eo5Gqu
    WiU1c3f1YnntQ+Qw6MCcJjZLGeCi38B5duLsSj5+PHphIqtVQwvwQ1ZWW5Hg
X-ME-Proxy: <xmx:y3YYaxuSGwkieS6cWOgLpk4LiB3oglJisupfnmx6nqsTLqPp5n646Q>
    <xmx:y3YYa16JLsBBlvAhbXsZeBz4-79DJ2PaHFsGRvzLQ2zig0qXNdbBiw>
    <xmx:y3YYazcX1Ble2KfJY-VsSOWfcsgAsC4Q33s4QIzvveD8SVHDdtRyWg>
    <xmx:y3YYa1V7f_0afVy7IXNtdm9RjJfLC2u-YcBLaxoXeQ-s1njhKDYvFw>
    <xmx:y3YYa4UtvAgra-JAUEDCNVkTvOWpmPnV6tOMnUnHH2vTm78-sSkmgWDX>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 17122F60088; Tue,  8 Dec 2026 16:29:47 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AQTuYwOhV_MN
Date: Tue, 08 Dec 2026 16:29:26 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org, petr.pavlu@suse.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261208005001.15208-1-mason@kernel.org>
Subject: [PATCH v3 0/4] tracing: Reject event references on coming modules
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi everyone,

This is v3 of the AI generated fix for perf events on modules that fail to load.
Kernels without modules get a stub for strong_try_module_get() now, and nothing
else has changed.

- Patch 1: a fix for strong_try_module_get() itself.  symbol_get() can hit its
  BUG_ON() while a module is unloading.
- Patch 2: prep patch.
- Patch 3: the fix for tracing.
- Patch 4: BPF uses the function too.

A few other places can use freed memory if a load fails, and this series doesn't
change them: validate_probe_symbol(), trace_fprobe_create_internal(),
register_kprobe(), register_fprobe(), and perf events on synthetic events that a
module has created.

AI generated tests reproduce the use-after-free and the BUG_ON(), and both are
gone with these patches.  The ftrace and BPF selftests give the same results as
before.

Changes since v2:

- Patch 2: put strong_try_module_get() inside CONFIG_MODULES (Sashiko).

Changes since v1:

- Patch 3: use strong_try_module_get() (Steven, Petr).
- Patches 1, 2 and 4: new.

v2: https://lore.kernel.org/all/20261207201254.15208-1-mason@kernel.org/
v1: https://lore.kernel.org/all/20261204130200.15208-1-mason@kernel.org/

This is on top of v7.4-rc6, and patch 4 needs the bpf fixes in there.

Chris Mason (4):
  module: Remove BUG_ON() from strong_try_module_get()
  module: Move strong_try_module_get() to module.h
  tracing: Reject event references on coming modules
  bpf: Use strong_try_module_get()

 include/linux/module.h       | 31 +++++++++++++++++++++++++++++++
 include/linux/trace_events.h |  2 +-
 kernel/module/main.c         | 16 ----------------
 kernel/trace/bpf_trace.c     | 10 ++--------
 kernel/trace/trace_events.c  |  2 +-
 5 files changed, 35 insertions(+), 26 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
