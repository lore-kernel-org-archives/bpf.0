Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196444;
	b=ryCCexpHRcFSAhNyPMgK4tpuCdRA2eHTpVTCIDBhvZfYfbvjQzU4wZlXLtYhZAZwR00o
	 cyoMlKWKGxYEnhdEvgOqA4tR/cK1IsTXfRoYEOTLfbd0GQaGLq1Tx8HipcKzZI9G/XJqJ
	 BB+mDZfdaUrSwnHVG5fk7yfAA/Oto/qKDpiT4eeeJevuCCc0Vtvg2TgXnrfHauqVjbXud
	 j94KXBH1HnY8tnES+JN7FZubVm6Wn1FjNAL1uILjzh1KGfD56SLsf4rS3o8zt/7O28Ztq
	 fbZfuK0Wot6Lf9cS/SHuf5taCbRU4oMJmQdtloUxzssy/rj2ru5yDZ7+xF1NXaAhlFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pzo3rNLNBTYpxcl5CMmJm17o1rSyEMLPxxnnVf1CMp4=;
	b=3Tt2kxBMgiTboIp7VDt6Ju4R50qzPujA1itA0hcLTS4RoPMIlipO9Sdq8xUkNfqDYsco
	 JE1calZl5lU9fdTDWyBl2oKnAUjiKpSxdO1AHASFVXISM7dQ+13XtGtX1ubmFiT1guWX/
	 VkWVk+Qg6VWf1BpFHAc1MKIs4ZOthf+J/rtQ6LAAzZFpMZB0S1zQpkqHyH9p174gRfMud
	 5J4yCMqg+xZ8rk1+BoWRR5xWjZeQ1fk3isery8dv8THFFimNaf/aRjLNCsD+A+WcYgJjx
	 kbthNC/1cAeNGOZJtGNyjEYWg9gx+RMy54T/nVvIchdNUT+qnX6IDzBeAe9MgqPUCZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=gSMWLVe9;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC852606A6A6
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC852606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=gSMWLVe9
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc36c77d2cso8204605e9.2
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 13:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196442; x=1797801242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pzo3rNLNBTYpxcl5CMmJm17o1rSyEMLPxxnnVf1CMp4=;
        b=gSMWLVe9ff7NNVppdLG8NpFm16cdinu+hkGKBjy7+Ja+uIrqUN/444mwpyOTjwLNWq
         q8RxD3vCBjTC9rE3iMMSB9gMB0YJEcEIGtzRBh7xjYGU+HOq6rrfQCKJb8GDFpL85UyD
         zuZUKCcAz4JCRyykDAEV+g7SO2NGSPrvqdXDjlyRPd8bXZwAyyA02JJxV+NZEsQqDAA9
         CPMo+DY+iFpESvw6ffLFSfRtqNt89CZxYs6pTEDafcx9J/dKU1lautbMWpU7a7oNJB5o
         KKPI9aFe/8FSxv4l9AqbG7N2Eex6IESgx+rYuitexvRJHbySixcMjgre6m4LkFJDZpkO
         qDYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196442; x=1797801242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pzo3rNLNBTYpxcl5CMmJm17o1rSyEMLPxxnnVf1CMp4=;
        b=OSWMJWJ14iDFy+FPUPXzj9uH5mn+C7guH/b9mHvR5Rj/yqwT5Bphm9TWdFvdu51u0B
         7xUUv1nKP9WgbZmw3s5cAlBW/zmewNFsSkkDzDAtPo6mAHQCZ1tTtsqgtW1NCL3U+SGr
         BWPDHwIv2ZGcbAKsIyfXCTf8FT7CEOur+pgxJquDaNqM3PLa2Cm9iXt+9XJq1v30G1RU
         M937eoq18GCCz/4SkVNYikytcqFQUlaRYJEhoELxq1ikPfSjg8xwFaLFW71RC2W117wf
         0miijg9aww6DZsiD/m//2V6l9G9Zp0jPsBkIlPBvG0VnkjnXm16OERXoY8NkN2cBCzkz
         /aVg==
X-Gm-Message-State: APuU4Z9KtDKPJ6RkjDuq5iErgod809Masvq+j6WAd6h0aBsrgy8QhrZm
	6RUGZjQ0hlBzqJKYBtR8NNitgTbxvuxEgkWss2AQ10xmcTYeeGMXxh9JutAZi/s5cBg2TeRSEAV
	T2ABHf/E=
X-Gm-Gg: AZFdTZdPhHSr63qUcd+zfXJd3WnPjZsK0ePygJ629NwtW1415Pc6pxH4gwQ8QLCyyNI
	dXNmNAJccYrodYtTBrdcKqowkIhnu66bSy/3OpiBMAiPEQ+NOLPk/Z+q0dehL5ltJlOixwKJ85Z
	lzZGxwq7ciPpLPDsk7/3zjTYKd9J4fMc13KaHi9F6qWYVbAMx0LWJ5ShQRVTg/Xw+PG6/aNJdDE
	bnqeWDXpl9uMVMOVZtkFbdm43IyaAG2UBNFAPYmlrix0SrF/9vNmZA9X5jULNFWIhhEWma2W8cy
	kcg7O5ZnE6J7lzmuQaU38+odzwldO1rV+VnHhGfoYyQTd+NNd5yTEfspAutnlIXQmjl9z5f0oy/
	SjerkkXPOphKqJo15W8KHCRJzBZpbEGy4ADp1Nxtzx3bizXFJ0F9hRrTjpiqgp4VVdTKKPBSuxP
	jkWzLJoDrEdqYpKSjJKaLstPu8raMwnjI29Gb0jVIqljqnhGsoOBsYvNotEC5Z2OwcVko4ooyUu
	2bkPGLwVF4CkJYnakxDuuXoy+HgZ0n9CtT+chUq+ZRQvYJnD4BX2xSAw3UM/iJUe1wK2MJGC96o
	b+pF60F08lqKYrJffQIifAcvHQshTqJjdsUXCdNk8BDfviMvN+o6v+xuHlrqw9bNQ852FRGD
X-Received: by 2002:a05:600c:c093:b0:4bc:9068:fc57 with SMTP id 5b1f17b1804b1-4bc9068fe53mr41718805e9.14.1797196442279;
        Sun, 13 Dec 2026 13:14:02 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc28ad69fesm138549445e9.2.2026.12.13.13.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:14:00 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v2 12/12] Documentation: bpf: describe XDP multi attachment
Date: Sun, 13 Dec 2026 23:13:34 +0200
Message-ID: <20261213211334.3483437-13-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211334.3483437-1-razor@blackwall.org>
References: <20261213211334.3483437-1-razor@blackwall.org>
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

Document the attachment, ordering, verdict and query semantics of
BPF_XDP_INGRESS links, including how they interact with the legacy XDP
program.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2:
 - The revision and the fragment support of a native chain reset when
   the last multi link is removed, since the legacy program is
   reinstalled then (sashiko)
 - Describe the query of multi links only, XDP_NEXT as the
   bpf_redirect_map() lookup failure action, and drop the CAP_NET_ADMIN
   requirement (Alexei)
---
 Documentation/bpf/index.rst     |   1 +
 Documentation/bpf/xdp-multi.rst | 102 ++++++++++++++++++++++++++++++++
 2 files changed, 103 insertions(+)
 create mode 100644 Documentation/bpf/xdp-multi.rst

diff --git a/Documentation/bpf/index.rst b/Documentation/bpf/index.rst
index 638a00d42bc2..8a4bb28ecffa 100644
--- a/Documentation/bpf/index.rst
+++ b/Documentation/bpf/index.rst
@@ -34,6 +34,7 @@ that goes into great technical depth about the BPF Architecture.
    linux-notes
    other
    redirect
+   xdp-multi
 
 .. Links:
 .. _BPF and XDP Reference Guide: https://docs.cilium.io/en/latest/bpf/
diff --git a/Documentation/bpf/xdp-multi.rst b/Documentation/bpf/xdp-multi.rst
new file mode 100644
index 000000000000..fa984a6a06f2
--- /dev/null
+++ b/Documentation/bpf/xdp-multi.rst
@@ -0,0 +1,102 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+====================
+XDP multi attachment
+====================
+
+The ``BPF_XDP_INGRESS`` attach type lets several applications attach XDP
+programs to the receive path of one network device. Each attachment is a
+``BPF_LINK_TYPE_XDP`` multi link. The existing netlink and ``BPF_XDP`` link
+interfaces keep managing a single legacy program on the same device and mode.
+Their ``XDP_FLAGS_UPDATE_IF_NOEXIST`` and ``XDP_FLAGS_REPLACE`` flags only
+apply to the legacy program, and removing the legacy program leaves the multi
+links attached.
+
+Attaching
+=========
+
+Use ``BPF_LINK_CREATE`` with ``BPF_XDP_INGRESS`` and the device's ifindex.
+Set ``link_create.xdp.mode`` to ``XDP_FLAGS_SKB_MODE`` for generic XDP or
+``XDP_FLAGS_DRV_MODE`` for native XDP. Native mode requires a driver with XDP
+support. Stacked devices propagate the attachment to their
+lower devices in the same way as a legacy native program.
+
+A link is appended by default. ``BPF_F_BEFORE`` and ``BPF_F_AFTER`` place it
+relative to another multi link or program, given by ``relative_fd`` or, with
+``BPF_F_ID``, by ``relative_id``. Set ``BPF_F_LINK`` if the reference names a
+link. ``expected_revision`` rejects the request with ``ESTALE`` if the
+attachments changed since the revision was queried. Zero skips the check.
+
+``BPF_LINK_UPDATE`` replaces a link's program in place. A link is released
+with ``BPF_LINK_DETACH`` or when its last reference is dropped. A chain holds
+up to 63 links.
+
+Execution order
+===============
+
+Multi links run in their attached order, followed by the legacy program if
+one is attached. A program returns ``XDP_NEXT`` to continue with the next
+program. ``XDP_NEXT`` from the last multi link, with no legacy program,
+results in ``XDP_PASS``. Any other verdict ends the chain. Each program sees
+the packet geometry changes made by the programs before it. ``XDP_NEXT`` is
+also accepted as the lookup failure action of ``bpf_redirect_map()``, so a
+program can redirect to an ``AF_XDP`` socket or device when the map has an
+entry and let the chain continue otherwise.
+
+The legacy program keeps its original verdict semantics: whatever it returns
+is the final verdict, including a return value of ``XDP_NEXT``, which drivers
+treat as an invalid action.
+
+Native members and the legacy program must agree on fragment support. The
+first multi link fixes the fragment support of the chain until the last
+multi link is removed. Generic mode chains require linear packets, so they
+cannot be attached while TCP header-data split is enabled on the device, and
+header-data split cannot be enabled while one is attached.
+
+Unregistering the device detaches all multi links. Open or pinned links can
+still be inspected afterwards, but no longer report a device or mode.
+
+While multi links are attached, drivers run an internal chain program.
+Invalid-action warnings and XDP tracepoints raised by drivers report that
+program, which has no ID or name, rather than the program that returned the
+verdict. Attach ``fexit`` to a member program to see its verdicts.
+
+Query
+=====
+
+``BPF_PROG_QUERY`` with ``BPF_XDP_INGRESS`` reports the multi links of a
+device in execution order, in the same format as tcx. Native and generic XDP
+cannot be active on a device at the same time, so the query reports the mode
+that has multi links. The legacy program is reported by rtnetlink as before.
+
+``revision`` changes when multi links are attached, detached or updated. It
+starts at one and restarts when the last multi link of the device is removed.
+
+rtnetlink reports a mode as attached while it has multi links. The program
+ID attributes are only present for a legacy program, so a device with only
+multi links reports an attached mode without a program ID.
+
+``bpf_link_info.xdp.attach_type`` is ``BPF_XDP_INGRESS`` for a multi link and
+``BPF_XDP`` for a legacy link. ``bpf_link_info.xdp.mode`` is
+``XDP_FLAGS_SKB_MODE``, ``XDP_FLAGS_DRV_MODE`` or ``XDP_FLAGS_HW_MODE``, and
+zero once the link has no device. The link's fdinfo shows the same values.
+
+libbpf
+======
+
+``bpf_program__attach_xdp_multi()`` creates a multi link. ``mode`` selects
+``XDP_FLAGS_SKB_MODE`` or ``XDP_FLAGS_DRV_MODE``.
+
+.. code-block:: c
+
+    #include <bpf/libbpf.h>
+    #include <linux/if_link.h>
+
+    struct bpf_link *attach_first(struct bpf_program *prog, int ifindex)
+    {
+	    LIBBPF_OPTS(bpf_xdp_multi_opts, opts,
+			.flags = BPF_F_BEFORE,
+			.mode = XDP_FLAGS_DRV_MODE);
+
+	    return bpf_program__attach_xdp_multi(prog, ifindex, &opts);
+    }
-- 
2.47.3

