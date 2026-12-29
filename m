Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.74.67.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537294;
	b=R0TS96Nd5ww9wVOOn4hWOTPAMvNBCQdETQ2R2Of26CzqZAPEwP+HnRZCji2f7LdSOq5w
	 GHgYmAdQJD2ct2Gg3hd42dTl7xfHe19/DIwQmWMYhgT4RejNEpELgNfbH5Ns0ob1XuxIE
	 /oq01Le4BafRACTHoLnZ/IoF8rxK2yFqmVd2Dr/Ttpk+DoYA0XH935uhoy0Yx89HyO4Ou
	 DDjV2TtBtP6880vPXaAY9QILa0R0nYhjpyPwFLSDQrwIVT5bSBgKsgnFTgnB5q1hbsa/T
	 xVlTcLAujtr8reGn3ymY+t4JCcv6J8uqA+OGayUbUv0ElDv5NYu+ar/5Ji7oJ5SrQqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537294;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=J7XLenR+1vpUl0ZZCuaKwlcxEbQTuoURqJYxRrhIO8Y=;
	b=QoiF9gphuxWo1dZ9Y7X6xjnHyfeV58S5iGN+s0/CZXT2rfd+EFX/3CeyHbvO8QKQ3zwt
	 ZJuGwDbJjOxoSQANlGPQ2k8U+4A9KD/aZHaVv2TqQZheMgnNhJwwA1auWObxTYpOp8dpx
	 qUQzIzRuZV8LIR081/Pg+DitVayYa+ZeWRJjMJbAlJ0VhxLsXpUYeTGl365B0rjLSYUE9
	 SWoMuYM7NIbKCzarUVLrGhzAkR018F/NJMJ9b0mw42GmNZXCNepLY2pH2vkIkAwVtMPqW
	 aENRMc+WhnFAY/RaKq117tLz6jxRwl/sx+5vJINDB0gLR/1AzNlpc1/qfWudgLtR5hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=poczta.fm;
	spf=pass smtp.mailfrom=poczta.fm;
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=WNW60IcV;
	arc=none smtp.remote-ip=217.74.67.63
Received: from smtpo63.interia.pl (smtpo63.interia.pl [217.74.67.63])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345F5606A330
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 09:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 345F5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=poczta.fm
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poczta.fm
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=WNW60IcV
Received: from localhost (unknown [80.68.231.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by poczta.interia.pl (INTERIA.PL) with ESMTPSA;
	Tue, 29 Dec 2026 10:41:20 +0100 (CET)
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
Subject: [PATCH net v11 0/6] xdp: fix page_pool leaks
Date: Tue, 29 Dec 2026 10:41:11 +0100
Message-ID: <20261229094117.425334-1-sst@poczta.fm>
X-Mailer: git-send-email 2.98.0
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
	t=1798537283; bh=J7XLenR+1vpUl0ZZCuaKwlcxEbQTuoURqJYxRrhIO8Y=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=WNW60IcVC9N7ahubPeSCGhBDp0xR0ymH1sEaEBPJ7+XJhAJ1cV0TGCjC9Og/mOFNI
	 +AJmshfU4tbsu+u8lBiuVkzen9n9hLGXDfSyL84TIa2vmxWrmrOOcD7Powod9HsazH
	 0i/ltS9husttPHLoi4Tj1b5GgGiySrZgOxiMqmSs=

Hi,

when an XDP program shrinks a frag away with bpf_xdp_adjust_tail(),
xdp_buff_shrink_data() frees it according to xdp->rxq->mem.type. Generic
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
  frees page_pool frags on tun (generic XDP) and veth, and fails on a
  kernel that sets TAINT_BAD_PAGE or TAINT_WARN
- patch 6: selftests for patch 2

An skb that veth turns into a frame on XDP_TX or XDP_REDIRECT still
leaves as MEM_TYPE_PAGE_SHARED, as today, so its page_pool pages are
released instead of recycled. That is not a leak; recycling them comes
as a net-next follow-up (Maciej).

Thanks to Octavian and Maciej, who started this series, and to Jiayuan
[1] and Dudu [2], who posted fixes for the same bug.

Testing (x86_64, QEMU via virtme-ng, KASAN + DEBUG_VM + DEBUG_NET), on
net at 38541e187605:
- without the fixes, xdp_shrink_frags/tun and, run on its own,
  xdp_shrink_frags/veth report "page_pool leak" and fail on
  TAINT_BAD_PAGE, while veth_tx run on its own passes; in a full run
  the subtests after tun skip, as the bit is set already; both
  subtests of patch 6 fail
- without only the reset to MEM_TYPE_PAGE_SHARED in veth_xdp_get(),
  page_pool WARNs and xdp_shrink_frags/veth_tx fails on TAINT_WARN
- with the series, all of them pass, and ./test_progs -t xdp passes (34
  tests, 163 subtests), with no splats
- the AF_XDP tests are in drivers/net/xsk.py now, which passes with the
  series (124 cases, 20 expected failures over veth); with the
  XDP_ADJUST_TAIL_SHRINK_MULTI_BUFF entry of VETH_XFAIL dropped, its 8
  cases pass with no splats, and without the fixes they pass too, but
  report "page_pool leak" and set TAINT_BAD_PAGE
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

v10->v11:
- rebase on net (Jakub); bpf_xdp_shrink_data() is xdp_buff_shrink_data()
  now, so the commit messages say that
- patch 5 (Sashiko):
  - also check TAINT_WARN, which page_pool sets when a plain page is
    returned to it, so that veth_tx fails if the frame keeps the
    page_pool mem type
  - skip a subtest that starts with either bit set, instead of passing
    it; also skip, with a reason, when the taint cannot be read and on
    pages other than 4K
  - say that bad_page() only checks pages with page checks on
  - wait for the count of shrunk buffs with frags that the subtests
    check, not for a separate count
  - create the veth namespaces with netns_new(), and detach the
    programs before freeing them, so that no late packet runs one in
    the next subtest
  - keep three pings: page_pool notices a plain page returned to it
    when it allocates from that page again

v10: https://lore.kernel.org/netdev/20261215125616.908046-1-sst@poczta.fm/
(links to earlier versions are in its cover letter)

[1] https://lore.kernel.org/bpf/20260911135711.109338-1-jiayuan.chen@linux.dev/
[2] https://lore.kernel.org/bpf/20261021155645.69120-1-phx0fer@gmail.com/
[3] https://lore.kernel.org/netdev/aw3POmK%2Fadhq9Eh0@boxer/

This series was prepared with an AI coding assistant (Claude): the code
of patches 1-4 is Alexei's diff, which the assistant split and wrote
the commit messages for; it also wrote patch 6, the TAINT_BAD_PAGE
and TAINT_WARN checks of patch 5, and ran the tests.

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
 .../bpf/prog_tests/xdp_adjust_tail.c          | 137 +++++++
 .../bpf/prog_tests/xdp_shrink_frags.c         | 379 ++++++++++++++++++
 .../test_xdp_adjust_frags_tail_grow_lo.c      |  25 ++
 .../selftests/bpf/progs/xdp_shrink_frags.c    |  42 ++
 7 files changed, 619 insertions(+), 17 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/xdp_shrink_frags.c
 create mode 100644 tools/testing/selftests/bpf/progs/test_xdp_adjust_frags_tail_grow_lo.c
 create mode 100644 tools/testing/selftests/bpf/progs/xdp_shrink_frags.c


base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.98.0

