Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843538;
	b=hQ0Bu8OZuNY2J6WpmAHYmtW3bBBLOkb5vGqxs37JFG/wfNeC6SUjTa+yADIOB/845dEN
	 +sQ0WTkKr7Fr61E9KY8AtoG3G6SElEL6MDS5vXtJslPh4mmyJlgU2giB2TqC1ZxhQK0kN
	 dkB0bV+LNJ2V334xUTVXeP1YUzs3VFeIFdrA3ruRttx5Cl+90g7DgYPOCwHBN9JMFYt9x
	 Cxs4BQ90sZvkGfb4lv4eaoppH+MqKkqay9kD8Yz/au76vL5369ZQCkC6Z9Zwg7+URJ07D
	 1m5T9DPFI2T8a8A6XCQN3QGEIVq2/9Uy6vABBn4HtGl7vQXciIElyJF9JiDsnkIBG/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843538;
	h=DMARC-Filter:DKIM-Signature:X-QQ-XMRINFO:X-QQ-XMAILINFO:Received:
	 X-QQ-mid:Message-ID:From:To:Cc:Subject:Date:X-OQ-MSGID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=355FfshsZJcEHsO2ujN8nI5DVspzaPOQ8IS2ni4pFtc=;
	b=jLyr930sNuSawBm+fDKXKKMWShh5IHO/h/wW2pHU91Rr12zwHDNrb31Bw4hMmX/5g5iC
	 E4N1FhigKOfuajNiWWDDEIB8+JGrFVAc3SPDLZmBBBJaOmbnOMc0qBOpR5+8yWoOCX36A
	 X3kdVej/3OWt8ZkDqs90gbz9Pdqj3FblrV+4BPgVWOuBNXGguMokbVpszmzvTbtdmYEjI
	 9/v+DrqYhTAHdgvoEnaAvFn8wmNMwKU0zcDcOAQpB1za3Qvysmhq/gpJBggPdKw/dE2ly
	 2xw79YgGUpKDbfRESCiuDG0wkPIe3TED8iAeVC7mHwCjk5hQALWoo7HTWT1ct1NSwdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=w1iMtCQT;
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A82A606A31A;
	Mon, 21 Dec 2026 08:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A82A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=w1iMtCQT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797843535; bh=355FfshsZJcEHsO2ujN8nI5DVspzaPOQ8IS2ni4pFtc=;
	h=From:To:Cc:Subject:Date;
	b=w1iMtCQTlHwhoHM3UIZgq34PanTtYQRFKoLZ+b6wINoqw7DDmDZgm+WWLUn2fLW/f
	 FIkt+sFv2U1xtdDdqwfUfzZrcaOb0ibm8AnHgzEedHseEMj7XW1eW1ZJgh4zadMgVX
	 vkwjnbIyhbpvck5s2hpzKtT2bd20j4z74ljiC6jg=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-XMAILINFO: N2zgDHximsrqbf3PGJm5IY9R6edXJn94uIEBhkdRE7aYN5Ti55bzrqn8VcDUsT
	 pTh0ArnzAzvcgcwuMHIWFW55SaK9gpXvqHgnV/l3WBtSocwRBeWnhuYAhVexJ3+dSGRc8zf8TSqDf
	 4iDsQvhojgzMkxcqgn+tOxQd+77etfsJT9CoeSUr+0qiUFrKGmeMcwNbLVhH2gTWrKAaPpXDRmGB5
	 JS5ATaig59vahobfzfcJxHtpUX5GI7eIb1lHENtQFVINxCSI/9cTc4Ak7bDAzFyYa60Jx8srEZMnE
	 /pIPDEvTEn5MrSXsrVkuJNLxkq0gVODaMAGrKRCXFjF8b1mXYbJVjRa5LN2NuEfLcfqtvo8HzidbT
	 CEX2/V0BDP9/5jPp6GsO03zN9aLkxvEKPQ8GQUWIEYQ//d47S1chKGtKwSlUtyGtwVniLPGGMM8UH
	 GuNTKHhMHn2ENy8rqbEvU1WkdODz7Xf3SPAQ+kkAuAF+Q+6xs8vsKMlWGKcDduEQBcQtp7tv14xlV
	 wuqeftmLPMjAE7oHlO8W1FH6JdVXpMBrv0vaLeDm/VUZydYD/rPr889pFMx/bb7Nlpobz25bsNCRT
	 IqQSPbec2bjbSlPFIK4cm/iesJpGBSsK+QEUqcKi6r6mCz4soKBQg0QyJ7xdkjffyFVnkyy5A7A9r
	 8NqBADFneDSFpRKzOPztJrfpfAjqUwnN1QskkTENT0xrMV+9ZvNVOp8w0mKczqqIIoYGqQFvBvgQo
	 7Oh8f8xddAilWbo8+uBUif+9Bj2Wqi6j7+1ChCZ+qSMPr+cykyDN5m1sottGMDFvPl6To0pz/jN10
	 vz0BebbxLtCul9pc7AkuaEdQNFDicc6Xid63gpHALHwMIXiOenOIFnSODZtAvngMiBZ8BtDMN5usj
	 QiIwIaXLCcrlnYT1X8yAJJiK2Yz/j0TkrB1O1sf7JHy2R8CPajImtpzQl79z+uroYRZ3KkbjhmStK
	 dIaXX6/bohO2lEOFamikXdaAXHhJ712MviV57mgy9arJR1a/7ViBrBrkeqO7sAKrpkyyfOVQpoazq
	 Zk522UwRi5sJit7nbr34FPzKyXXl5+WzABFY9OPQf9GB6ZgJUhIsxDecxS4ttS/GSYK3ITolJrLIp
	 tBIWOhwgnnUkyNsuJ2m3FiFUihbRGJmUTAyEmJo2uANvCQ==
Received: from kyz ([2409:8a00:1853:6640:54ec:ab2e:5394:1b76])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id EB02F807; Mon, 21 Dec 2026 16:58:48 +0800
X-QQ-mid: xmsmtpt1797843528tiksdua2s
Message-ID: <tencent_0A28E05B355AB17B71C071620BC869EA240A@qq.com>
From: Yunzhi Ke <1578597627@qq.com>
To: Andrea Mayer <andrea.mayer@uniroma2.it>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: Simon Horman <horms@kernel.org>,
	Stefano Salsano <stefano.salsano@uniroma2.it>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/3] seg6: fix decapsulation bypass of Segments Left and HMAC validation
Date: Mon, 21 Dec 2026 16:58:44 +0800
X-OQ-MSGID: <20261221085845.1980-1-1578597627@qq.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

This series fixes three issues in the SRv6 receive path found while
retesting the SRv6 HMAC receiver-validation work on v7.4-rc7. It is built
on a clean net tree, independently of the earlier SRv6 HMAC
receiver-validation series. That series v2 has split out its
net/ipv6/seg6_hmac.c change, so the two series now have no file overlap
and can be applied in either order. This series touches seg6.c,
seg6_hmac.c, seg6_local.c, net/core/filter.c and the seg6 sysctl
documentation.

1/3 seg6: reject malformed SRH during decapsulation

seg6_get_srh() returns NULL both when the packet carries no Routing Header
and when a Routing Header is present but invalid. decap_and_validate()
treats NULL as "no SRH", so a malformed SRH with Segments Left > Last
Entry+1 is decapsulated instead of being dropped, bypassing both the
Segments Left check and seg6_hmac_validate_skb() even when
seg6_require_hmac=1.

Return ERR_PTR(-EINVAL) for a malformed SRH, keep NULL for -ENOENT, and
also keep NULL for an unrecognized Routing Type with Segments Left == 0,
which RFC 8200 section 4.4 requires a node to ignore. A non-type-4
Routing Header with a non-zero Segments Left is an error. Other negative
ipv6_find_hdr() errors (for example -EBADMSG) are propagated as
ERR_PTR(ret).

2/3 seg6: enforce seg6_require_hmac on decapsulation without SRH

When seg6_require_hmac is 1, a packet without any Routing Header was
decapsulated without any check, so omitting the SRH bypassed the
mandatory HMAC policy. Make seg6_hmac_validate_skb() accept a NULL srh
and call it unconditionally from decap_and_validate(). This covers every
decap behavior that uses decap_and_validate(): End.DX2, End.DX4,
End.DX6, End.DT4, End.DT6 and End.DT46. The default value 0 keeps
accepting SRH-less packets, and -1 still ignores HMAC.
Documentation/networking/seg6-sysctl.rst is updated to describe the new
meaning. The RFC 8986 End flavors path does not need a separate check
because SEG6_LOCAL_PKTINFO_NOHDR has no entry in flv8986_act_tbl and
already hits the default drop.

3/3 seg6: enforce seg6_require_hmac in NEXT-C-SID End/End.X

The NEXT-C-SID flavor is handled by end_next_csid_core() and
end_x_next_csid_core() before end_flv8986_core() is reached. With a
non-zero SID argument these functions advance the compressed SID list and
forward the packet without looking at the SRH or at seg6_require_hmac, so
a packet without an SRH (or without an HMAC TLV) was forwarded even when
seg6_require_hmac=1. Run seg6_get_srh() and seg6_hmac_validate_skb() via
a shared helper after the argument-zero shortcut and before advancing the
argument.

Testing on v7.4-rc7 (KASAN config, isolated netns topology):

  A  compliant SRH, no HMAC TLV                     drop (0)
  B4 no SRH, IPv4-in-IPv6 to End.DT4                drop (0)
  B6 no SRH, IPv6-in-IPv6 to End.DT6                drop (0)
  C4 malformed SRH (hdrlen=6,SL=2,Last=0)           drop (0)
  C6 same, inner IPv6                               drop (0)
  D4 compliant SRH + valid HMAC TLV                 delivered (3)
  D6 same, inner IPv6                               delivered (3)
  E  unknown Routing Type 99, SL=0, hdrlen=0,
     no SRH in the segment list, require_hmac=0     delivered (3)
  F  NEXT-C-SID End/End.X, non-zero argument,
     no SRH, require_hmac=1                        unpatched: 6 forwarded,
                                                    v2: 0

E was measured with an unknown Routing Type 99 (SL=0, Hdr Ext Len=0),
not with Type 2: Type 2 is Mobile IPv6 and is rejected by the generic
IPv6 input path before seg6local, on both the unpatched and the v2
kernel. With Type 99 the packet reaches seg6_get_srh(), is ignored as
required by RFC 8200 section 4.4, and is decapsulated on both kernels
(inner IPv4 delta = 3). F is measured with nstat Ip6OutForwDatagrams:
6 (3 End + 3 End.X) unpatched, 0 with v2.

SRv6 selftests (tools/testing/selftests/net/srv6_*.sh): 12 passed and
1 skipped (srv6_encap_lookup_l3vpn_test.sh, "seg6 encap lookup attribute
not supported") on both kernels, 0 failures. This includes
srv6_end_next_csid_l3vpn_test.sh and srv6_end_x_next_csid_l3vpn_test.sh.

Changes since v1 (addressing Sashiko review and the follow-up review):

- [PATCH 1, Medium] A non-type-4 Routing Header with Segments Left == 0
  is now treated as "no SRH" (returns NULL), so End.DX2/DX4/DX6/DT4/DT6/
  DT46 keep decapsulating such packets when RFC 8200 section 4.4 says
  the Routing Header must be ignored. Only non-type-4 with SL != 0, or a
  malformed type-4 SRH, returns ERR_PTR(-EINVAL).
- [PATCH 1, Low] Fixes: now points at 140f04c33bbc ("ipv6: sr:
  implement several seg6local actions"), which introduced the ambiguous
  NULL return and the decapsulation bypass, instead of 5829d70b0b6c.
- [PATCH 1, note] The commit message now states explicitly that a
  negative ipv6_find_hdr() result other than -ENOENT (for example
  -EBADMSG for a malformed extension header chain) is propagated as
  ERR_PTR(ret), not only malformed SRHs.
- [PATCH 2, Low] The NULL-SRH policy is no longer open-coded at the call
  sites: seg6_hmac_validate_skb() handles srh == NULL itself
  (tlv = srh ? seg6_get_tlv_hmac(srh) : NULL) and decap_and_validate()
  uses a plain seg6_hmac_validate_skb(skb, srh) call. seg6_push_hmac()
  is left untouched, and Fixes: points at 140f04c33bbc.
- [PATCH 2, Medium] The end_flv8986_core() hunk was removed because
  SEG6_LOCAL_PKTINFO_NOHDR has no entry in flv8986_act_tbl and the
  function already drops such packets; the commit message now says so.
- [PATCH 2, Medium] The user-visible change of seg6_require_hmac is
  documented in the commit message and in
  Documentation/networking/seg6-sysctl.rst; the commit message lists all
  decap_and_validate() callers (End.DX2/DX4/DX6/DT4/DT6/DT46) and the
  SRH-less/reduced-encapsulation traffic that is now rejected when the
  sysctl is 1.
- [PATCH 3, High] New patch: end_next_csid_core() and
  end_x_next_csid_core() run the HMAC check after the argument-zero
  shortcut and before advancing the compressed SID list, through a
  shared helper, so the NEXT-C-SID End/End.X bypass is closed without
  charging the arg==0 path twice or changing IP6_FH_F_SKIP_RH semantics.


Yunzhi Ke (3):
  seg6: reject malformed SRH during decapsulation
  seg6: enforce seg6_require_hmac on decapsulation without SRH
  seg6: enforce seg6_require_hmac in NEXT-C-SID End/End.X

 Documentation/networking/seg6-sysctl.rst |  3 +-
 net/core/filter.c                        |  2 ++
 net/ipv6/seg6.c                          | 21 +++++++----
 net/ipv6/seg6_hmac.c                     |  2 +-
 net/ipv6/seg6_local.c                    | 44 ++++++++++++++++++++++--
 5 files changed, 62 insertions(+), 10 deletions(-)

