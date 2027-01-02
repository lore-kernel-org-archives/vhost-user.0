Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873584;
	b=1GIvdFoGbcV5s3fua1v7SGxtipD53TMf4TDI+wOH0WGtFJCmVKMRYlN8m71Mr48iFOKw
	 vsIayorwitpvissay3vBLhh2TZE/j+ZPqoHsK3tUiZvl2eySTb9In3WJse1VmeXIOSVRn
	 +bEQ8Be/PdmxSZjLRgDSsNFFai3Yj9r4fqFUwTQ+jUUbM0yobmnYSz/t+m8lanwwbhLon
	 GyCEbtJAePZXV4++8VwUFwZDza20cLphSqJBi+XETP9O5KNILOAogHGaBnFBqf15x7p/i
	 BTlGk27SgTKHDxxtrHFHhkqtO+hhfGfF6Sko70C4gdBJInZkIH44pzY9LHs7xIeo8IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873584;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=AGOG33AjQ/Dclj+UqaL7N6E7q+LyotDwj38KChpWaos=;
	b=GGV7zVw97NSfI6YqDUcVFNQ2G8b+eQ3CxfzB3rlCj/cqzaYQUM6qPeUADsxAIRhbzn/3
	 Q7U4bVIUu13Y3fQZyPQeJZvwgy2BsK6iM9h8Gl94fFo7K0cnaIRlmnYyungi/QT8vgLg4
	 607VJkUakNWM+jQsOul0tGRpskBgrTKnDnFkRUjoUuFrJ3YwoKmvFei7jtVZd+djtwTnB
	 0IBtA5sWkY3tLhhTSlk3Uh1Dc1AJBFdPjwf46JaaYSiBG/YPazZ0gVQqotzOiIXpbVkwI
	 KLdVIjJUX0eE2zMzyAB32mOgersrfH/K7xTx+E739JwRTCGjHIjXKZT1KIPTSS1o40Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C1RVC0RU;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD735606A31F
	for <vhost-user@lists.linux.dev>; Sat,  2 Jan 2027 07:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD735606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C1RVC0RU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798873582;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AGOG33AjQ/Dclj+UqaL7N6E7q+LyotDwj38KChpWaos=;
	b=C1RVC0RU06n93vS/mKuBu+zkTVMBZMavYAtlozyBAy97xz+Qj0xjYPa8QZfFs2qBtadogo
	9nLfkiYsBpMSCjgQRcjeGSz9HwYVn09tQBrxSH3RxXyJGO1HPpvruBO0axJUMxGK9eN4AD
	DPsZycq9XIOXmqYTM9G69lyPAAG5+nM=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-437-Gj1hnXgnMvKxyVzgAOBzmQ-1; Sat,
 2 Jan 2027 07:06:19 +0000
X-MC-Unique: Gj1hnXgnMvKxyVzgAOBzmQ-1
X-Mimecast-MFC-AGG-ID: Gj1hnXgnMvKxyVzgAOBzmQ_1798873578
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D0656195608C;
	Sat,  2 Jan 2027 07:06:17 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 205F21956086;
	Sat,  2 Jan 2027 07:06:16 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:30 +0400
Subject: [PATCH v10 12/26] docs/interop/vhost-user-gpu: document socket
 lifetime
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20270102-issue-4848-v10-12-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 vhost-user@lists.linux.dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1645;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=SN8hu6zxAHW0YkTM3OeUPEmIF85zLwI7qO5vT08TL60=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG8MNUjwGRHqdSFtdH9FPjF5FheQa5T/JdAF
 FWvdPKVyWCJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvAAKCRDa6OEJdZac
 5fWyEACcWMhtu6mcft8rEaRQpYjzKT+njoYwyFQ+h2pcfqjitlZ0EQUChOwNwuZuYrMypEbddTo
 EhklUobMmI0DZ/JC1f4yTONC5IiB2Bmr/5Y/Uj+W5a6fEaoOt9nBB/nlBH4jNNDlOT/5UJqTZ2I
 sNhnRjBNB5p7RowLGFEYfRvn8cg0nMNBhiPE114l90QMv4JoIfspcKkL1X5cMNhUvzPNsC1oT2W
 tIPpIcFztr/cfOgo4ub2pONeY/Pk1qJf/bR4CwvsNdT7Q7KIdQcvS9PB3um5BURIpcwDV6HCu3D
 /XAJg7pHMI8COnYc5GKqkn3b6rZlR8L3DTZ2/2g5j3lYmauqWPkKXk9N7rTpVYVlfvfEesYjl3p
 38MoPl2rsQmEl9go26moRoPP5QXhyYuN+DsJvADBBpdbIheH7GH97CG/rmvyg2cak1BWV1uPJ29
 C3D8wicIS1fgCIyr6e/2ujGIVfJAOYQbKOFZx5m9xRTwYupW32LlxL5HaC+Ofb1igtau72FMZoS
 XSGwrtLp29L7zhW0LgkDssJLq6PIfe6GmpR/SsIVztoCUXCvayEju5vzfqGtyPBy+/L4oHhfsvN
 0LYpWmcgeA4rtoMwZdDUwmht0AH64b05IXuoHa6zL78eKoxtQM/uuTIaBBrkPClVdzU/Kw+KrS8
 8NaJH0VZKTMWlbg==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: 8ooEPcz54O7k0BDglBOwuN91FdYuspWc57hHTy08eR8_1798873578
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

The protocol does not say whether VHOST_USER_GPU_SET_SOCKET may be sent
more than once, nor what happens to outstanding replies when the device
stops. QEMU sends a new socket on each device start, and a front-end
may also keep the socket across a restart, so the back-end has to
replace the socket and discard stale replies.

Document both cases.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 docs/interop/vhost-user-gpu.rst | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
index 6e65a1b78741..ac4dc6c59c9f 100644
--- a/docs/interop/vhost-user-gpu.rst
+++ b/docs/interop/vhost-user-gpu.rst
@@ -187,6 +187,23 @@ New messages and communication changes are negotiated thanks to the
 Communication
 =============
 
+Socket lifetime
+---------------
+
+The front-end may send ``VHOST_USER_GPU_SET_SOCKET`` more than once,
+for example on each device start. The back-end must then stop using the
+previous socket, including any reply it was waiting for.
+
+A new socket resets the protocol state: no protocol feature is
+enabled. The back-end must negotiate the protocol features again on
+the new socket.
+
+When the device is stopped, the front-end may close its end of the
+socket or keep it for the next start. If it keeps it, replies to
+requests sent before the stop may still arrive after it. The back-end
+must consume and discard replies to requests it abandoned, so they are
+not taken for the replies to later requests.
+
 Message types
 -------------
 

-- 
2.56.1.663.g77904e546de3

