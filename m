Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.74.67.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339394;
	b=4dVRGuyVPwtDA1eMcD9JAtVW3lLvzE24vXUgurKlUwr0doKCWuAWisjAcerWq243g3TZ
	 JGdR2O1MVDLrK8om8EgENUsyO8Fv+DEH/y9ekPUe056V/GvKtmg6Pui3syTv1Ma6xzhIu
	 V9cWAO9h0UZ/2rz70R52E8697K+Lt/yDVYegR3qGsmspv0eLbxyEpXTxO+dSmpIdhediN
	 0576u8jMUJE8qBIorQLM6/T+3hVoJzO0mWwEwKQwiI+VmMk6xGZJuX/c+DiBGVPuKS8iJ
	 /etRcEnKbiEAGAiwqRuERwQu+e39fTiKJZG8lXj2EL4NadCxgVcU4I/eiYsNWosc0Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339394;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=otZ3y4nsLOog4RInXdU+pk14H9kjFUe/CcAgkoWnuL8=;
	b=Xe/HDvHjBo19P47RUhJ+dx/ba/2hXHAOqPKUm0KOO88XnmK9LO850LL3k7RhZDXUs3kx
	 5V9+aH9Z+Wphlf+RF5rf/vEsJit9G6GfDxla8whzj3hLK3hsrehmIlhDFiLUimx4KBWhV
	 uAJHwPmbWLHKSCBRZNu7JaEEjnpLl4pXZAajZvQntwYfTISoTANhPyEMjwUL5K/x1Oii9
	 uLsq7+9WtgkXdOcn5kD/Ok1EgRcX1BLO03AWLiU9W6TI8cutxUq3HVFR3T5SlR1Nbm1J8
	 7DndGsKFOr2mtNA+2uw3r50dUZK+n25t+L9Ebi2SbOrsU4QaCyMxaOu7XuRd+p9qM4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=poczta.fm;
	spf=pass smtp.mailfrom=poczta.fm;
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=pOC5qkWs;
	arc=none smtp.remote-ip=217.74.67.49
Received: from smtpo49.interia.pl (smtpo49.interia.pl [217.74.67.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AEC4606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 12:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AEC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=poczta.fm
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poczta.fm
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=pOC5qkWs
Received: from localhost (unknown [80.68.231.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by poczta.interia.pl (INTERIA.PL) with ESMTPSA;
	Tue, 15 Dec 2026 13:56:21 +0100 (CET)
From: Slawomir Stepien <sst@poczta.fm>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>
Cc: bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Dudu Lu <phx0fer@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Matt Fleming <mfleming@cloudflare.com>,
	Octavian Purdila <tavip@google.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Slawomir Stepien <sst@poczta.fm>
Subject: [PATCH net v10 0/6] xdp: fix page_pool leaks
Date: Tue, 15 Dec 2026 13:56:10 +0100
Message-ID: <20261215125616.908046-1-sst@poczta.fm>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=poczta.fm; s=dk;
	t=1797339385; bh=otZ3y4nsLOog4RInXdU+pk14H9kjFUe/CcAgkoWnuL8=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=pOC5qkWsbQag1JI5J3D/B1mZfdGlJM6IUo5RldziDq6ZEer//8o5cHhWsRRjz6/km
	 8c2cicvp1STbO1hdUDXRsMqlFCWwi3aYDzK7lW0TsS1DcfRJL/0XMwDMRjo+wO8/0z
	 mgEWjzvCimDUd36oGTVgeEVZDEmI8QvOAvrgJwFU=

Hi,

when an XDP program shrinks a frag away with bpf_xdp_adjust_tail(),
bpf_xdp_shrink_data() frees it according to xdp->rxq->mem.type. Generic
XDP and veth copy skbs into page_pool memory with skb_pp_cow_data(), but
run the program with an rxq info that says MEM_TYPE_PAGE_SHARED, so a
page_pool page is freed with page_frag_free(). syzbot reports it as
"BUG: Bad page state ... page_pool leak", and it can end in a
use-after-free.

As Alexei suggested on v8, the program now runs with a copy of the rxq
info on the stack that has the right mem type, and nothing writes into
the shared rxq info any more. The diff is split per path, as the bugs
came with different commits:

- patch 1: generic XDP, non-linear skbs
- patch 2: test_run sets its frag_size on a copy instead of in lo's rxq
  info, which generic XDP on lo uses too
- patch 3: veth, xdp_frames: the frame's mem type, set before the
  program runs
- patch 4: veth, skbs: MEM_TYPE_PAGE_POOL, and copy every skb that has
  frags, so that the frags the program sees come from rq->page_pool
- patch 5: Jiayuan's selftest from [1], used with their permission; it
  frees page_pool frags on tun (generic XDP) and veth, and now fails on
  a kernel that sets TAINT_BAD_PAGE
- patch 6: selftests for patch 2

An skb that veth turns into a frame on XDP_TX or XDP_REDIRECT still
leaves as MEM_TYPE_PAGE_SHARED, as today, so its page_pool pages are
released instead of recycled. That is not a leak; recycling them comes
as a net-next follow-up (Maciej).

Thanks to Octavian and Maciej, who started this series, and to Jiayuan
[1] and Dudu [2], who posted fixes for the same bug.

Testing (x86_64, QEMU via virtme-ng, KASAN + DEBUG_VM + DEBUG_NET), on
net at 548a0565220f:
- without the fixes, xdp_shrink_frags/tun and xdp_shrink_frags/veth
  report "page_pool leak" and fail on TAINT_BAD_PAGE, veth_tx passes,
  and both subtests of patch 6 fail
- with the series, all of them pass, and ./test_progs -t ns_xsk,xdp
  passes (35 tests, 210 subtests), with no splats
- on v9, which differs only in the copy condition of patch 4 and in
  patch 5: a reproducer that trims all frags of 8000-byte pings with
  generic XDP on a veth pair hit "page_pool leak", VM_BUG_ON_PAGE() in
  page_frag_free() and a panic without the fixes; with them, the
  reproducers for generic XDP, native veth XDP, XDP_TX and frames
  trimmed by the peer showed no splats, and full ./test_progs (on
  bpf/master) had the same failures as without the series
- not tested: page_pool frames from hardware drivers redirected into
  veth

Once this is in net-next, the XDP_ADJUST_TAIL_SHRINK_MULTI_BUFF entry
of VETH_XFAIL in tools/testing/selftests/drivers/net/xsk.py can go, as
Maciej noted in [3].

v9->v10:
- rebase on net
- patch 4: also copy an skb whose frags are all empty, which
  skb_is_nonlinear() misses; otherwise the program could free such
  frags, which are not from rq->page_pool, as page_pool memory (Sashiko)
- patch 5: check TAINT_BAD_PAGE around each subtest, so that tun and veth
  fail without the fixes, and fail when the program shrank no buff with
  frags; run the test serially, as the bit is global; reword the
  comments on why veth copies the ping and on the frame veth_tx bounces,
  and say in the commit message which subtests fail without the fixes
  (Sashiko)

v9: https://lore.kernel.org/netdev/20261127100132.1977890-1-sst@poczta.fm/
(links to v1-v8 are in its cover letter)

[1] https://lore.kernel.org/bpf/20260911135711.109338-1-jiayuan.chen@linux.dev/
[2] https://lore.kernel.org/bpf/20261021155645.69120-1-phx0fer@gmail.com/
[3] https://lore.kernel.org/netdev/aw3POmK%2Fadhq9Eh0@boxer/

This series was prepared with an AI coding assistant (Claude): the code
of patches 1-4 is Alexei's diff, which the assistant split and wrote
the commit messages for; it also wrote patch 6, the TAINT_BAD_PAGE
check of patch 5, and ran the tests.

Jiayuan Chen (1):
  selftests/bpf: add xdp_shrink_frags

Slawomir Stepien (5):
  xdp: run generic XDP on frags with a copy of the rxq info
  bpf: test_run: Set frag_size on a copy of the rxq info
  veth: use the frame mem type when running XDP on an xdp_frame
  veth: use the page_pool mem type when running XDP on an skb
  selftests/bpf: Grow test_run and generic XDP frags after a test run

 drivers/net/veth.c                            |  35 +-
 net/bpf/test_run.c                            |   9 +-
 net/core/dev.c                                |   9 +
 .../bpf/prog_tests/xdp_adjust_tail.c          | 137 ++++++++
 .../bpf/prog_tests/xdp_shrink_frags.c         | 330 ++++++++++++++++++
 .../test_xdp_adjust_frags_tail_grow_lo.c      |  25 ++
 .../selftests/bpf/progs/xdp_shrink_frags.c    |  44 +++
 7 files changed, 572 insertions(+), 17 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_xdp_adjust_frags_tail_grow_lo.c
 create mode 100644 tools/testing/selftests/bpf/progs/xdp_shrink_frags.c


base-commit: 548a0565220f0d095aa203f03f0c84dd33f5cebc
-- 
2.56.1

